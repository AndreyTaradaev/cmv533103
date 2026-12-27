# -*- coding: utf-8 -*-
"""Библиотека для симуляции прошивки R (Arcelik ALASKA V0 R6) на simavr + avr-gdb.

Содержит:
  * пути к инструментам (MiniCore avrocd-tools);
  * таблицы прошивки R (код АЦП <-> температура, ADMUX-канал);
  * генератор входного VCD (50 Гц детекторы сети на PD3/PD4 + 4 канала АЦП датчиков);
  * классы Sim / Gdb, проход по тикам TIMER2_OVF и съём дампа SRAM+I/O на каждом сэмпле.

Только ASCII в выводе скриптов (консоль PowerShell).
"""
import os
import re
import subprocess
import threading
import time

ROOT = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
SIMEXE = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\bin\simavr.exe'
GDBEXE = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\avr-gdb.exe'
ELF = 'fw_cmp/r_sim/R_wrap.elf'                      # относительно ROOT (символы)
HEX = 'fw_cmp/r_sim/R_wrap.hex'                      # относительно ROOT (прошивка)
RDIR = os.path.join(ROOT, 'fw_cmp', 'r_sim', 'sim_norm')
RBIN = os.path.join(ROOT, 'Arcelik ALASKA_V0_R6.bin')

F_CPU = 4000000
TICK_US = 65.0 * 64.0 / F_CPU * 1e6                  # 1040 мкс — период TIMER2_OVF
TICK_S = TICK_US / 1e6
ISR_ENTRY = 0x306C                                   # jmp из вектора 0x10 = TIMER2_OVF

# ------------------------------------------------------------------ таблицы R
_IMG = None


def rimg():
    global _IMG
    if _IMG is None:
        with open(RBIN, 'rb') as f:
            _IMG = f.read()
    return _IMG


def adc_code_table():
    """T °C (-30..+29) -> код АЦП из таблицы прошивки (flash 0x3B2A..0x3B65)."""
    b = rimg()[0x3B2A:0x3B66]
    assert len(b) == 60
    return {i - 30: b[i] for i in range(60)}


def temp_to_code(t):
    tb = adc_code_table()
    i = int(round(t))
    i = -30 if i < -30 else (29 if i > 29 else i)
    return tb[i]


def code_to_temp(code):
    tb = adc_code_table()
    return min(tb.keys(), key=lambda k: abs(tb[k] - code))


def volts_for_code(code, vref=5.0):
    """Напряжение на входе АЦП (В), дающее нужный 8-битный код при опоре vref."""
    return code * vref / 256.0


def volts_for_temp(t, vref=5.0):
    return volts_for_code(temp_to_code(t), vref)


ADMUX_TABLE = None


def admux_table():
    """Порядок сканирования каналов АЦП в прошивке (flash 0x3B26..0x3B29)."""
    global ADMUX_TABLE
    if ADMUX_TABLE is None:
        ADMUX_TABLE = list(rimg()[0x3B26:0x3B2A])
    return ADMUX_TABLE


# ------------------------------------------------------------------ VCD-вход
# Формат имени сигнала в simavr (sim_vcd_file.c): <ioctl 4 символа>_<index>.
#  ioctl порта = iogA..iogD (pin), ioctl АЦП = adc0 (index = 
#  номер канала ADC0..ADC7). vcc/avcc/aref через VCD НЕ задаются (берутся из
#  .mmcu или по умолчанию); при avcc=0 simavr берет vref=3300 мВ ,
#  поэтому вкачиваем напряжения в масштабе 3300 вместо 5000 — важен только код АЦП.
WIRE_IDS = {'iogD_3': '%', 'iogD_4': '&'}
MAINS = ('iogD_3', 'iogD_4')                 # детекторы сети 50 Гц (высокий = есть)
ADC_SIG = ('adc0_0', 'adc0_1', 'adc0_2', 'adc0_3',
           'adc0_4', 'adc0_5', 'adc0_6', 'adc0_7')
ADC_IDS = dict(zip(ADC_SIG, 'abcdefgh'))
AVCC_MV = 3300.0                             # фактическая опора simavr
# индекс сканирования прошивки -> канал АЦП (таблица 0x3B26 = 61 62 63 60)
IDX_TO_CH = ('adc0_1', 'adc0_2', 'adc0_3', 'adc0_0')


def mv_for_code(code):
    """Код 8-битного ADCH (ADLAR=1) -> напряжение сигнала adc0_N в мВ.

    simavr: reg10 = value*1023/vref; результат сдвинут влево на 6;
    ADCH = reg10 >> 2 → value = (4*code+2)*vref/1023.
    """
    return (4.0 * code + 2.0) * AVCC_MV / 1023.0


def mv_for_temp(t):
    return mv_for_code(temp_to_code(t))


def write_vcd(path, horizon_s, adc_events, door_hz=25.0, door_level=0,
              door_open=None):
    """Пишет входной VCD для simavr.

    adc_events: [(t_s, {vcd_channel: value}), ...] — изменения сигналов adcN
                (первый элемент — начальные значения, t=0);
    door_open:  (26.12, для длинных прогонов) список окон «дверь ОТКРЫТА»:
                [(t1_s, t2_s, '1'|'2'|'both'), ...]. Внутри окна — меандр
                25 Гц (50 Гц переключений, счётчик 0x01F6/0x01F7 не доходит
                до 0x32 -> «дверь открыта»), ВНЕ окон — статический НИЗКИЙ
                («дверь закрыта»). door_open=None -> прежнее поведение
                (меандр по всему горизонту, если door_hz > 0).
    door_hz:    частота меандра на PD3/PD4 (>0). ВАЖНО (26.12): PD3/PD4 —
                входы ДАТЧИКОВ ДВЕРЕЙ (счётчики-дебаунсы 0x01F7/0x01F6):
                импульсы 50 Гц = «дверь ОТКРЫТА», статический НИЗКИЙ = «дверь ЗАКРЫТА».
                door_hz=None/0 -> статический уровень door_level (0 = закрыто).
    Питание vcc/avcc = AVCC_MV постоянно.
    """
    ev = sorted(adc_events, key=lambda e: e[0])
    if not ev:
        ev = [(0.0, {ch: 0.0 for ch in ADC_SIG})]
    static_door = (not door_hz)
    half = 1 if static_door else int(round(1e6 / door_hz / 2.0))
    seg = None
    if door_open is not None:
        seg = [(int(a * 1e6), int(b * 1e6), str(w)) for (a, b, w) in door_open]

    # ИСПРАВЛЕНО 26.12: в door_open номера дверей человеческие ('1'=дв.1/PD4,
    # '2'=дв.2/PD3), а d_level вызывается с '3'/'4' (номер вывода). Ранее
    # сравнение w == which не срабатывало НИКОГДА -> дверь всегда «закрыта».
    _DOORNUM = {'1': '4', '2': '3'}

    def d_open(t_us, which):
        """True, если в момент t (мкс) открыта дверь which ('3'=PD3/дв.2,
        '4'=PD4/дв.1)."""
        for (a, b, w) in seg:
            w = str(w)
            if w in _DOORNUM:
                w = _DOORNUM[w]
            if a <= t_us <= b and (w == 'both' or w == which):
                return True
        return False

    def d_level(t_us, which):
        if seg is None:
            return None                       # прежнее поведение
        if not d_open(t_us, which):
            return 0                          # дверь закрыта: статич. низкий
        return (t_us // half) & 1             # дверь открыта: меандр 25 Гц
    t_end = int(horizon_s * 1e6)
    buf = []
    with open(path, 'w', newline='\n', encoding='ascii') as f:
        f.write('$timescale 1us $end\n$scope module logic $end\n')
        for nm in MAINS:
            f.write('$var wire 1 %s %s $end\n' % (WIRE_IDS[nm], nm))
        for ch in ADC_SIG:
            f.write('$var real 32 %s %s $end\n' % (ADC_IDS[ch], ch))
        f.write('$upscope $end\n$enddefinitions $end\n')
        # начальные значения (разносим по времени на 1 мкс, чтобы не было дублей #0)
        lv = (1 if door_level else 0)
        buf.append('#0 %d%%\n#1 %d&\n' % (lv, lv))
        t0 = 2
        vals0 = ev[0][1]
        for ch in ADC_SIG:
            buf.append('#%d r%.1f %s\n' % (t0, vals0.get(ch, 0.0), ADC_IDS[ch]))
            t0 += 1
        ai = 1
        n_ev = len(ev)
        t = half
        state = 1 if static_door else 1
        st3 = st4 = lv if not seg else 0
        while (not static_door) and t <= t_end:
            while ai < n_ev and int(ev[ai][0] * 1e6) <= t:
                ts, vals = ev[ai]
                for ch in ADC_SIG:
                    if ch in vals:
                        buf.append('#%d r%.1f %s\n' % (int(ts * 1e6), vals[ch], ADC_IDS[ch]))
                ai += 1
                if len(buf) >= 200000:
                    f.write(''.join(buf))
                    buf = []
            if seg is None:
                state ^= 1
                buf.append('#%d %d%%\n#%d %d&\n' % (t, state, t, state))
            else:
                n3, n4 = d_level(t, '3'), d_level(t, '4')
                if n3 != st3:
                    st3 = n3
                    buf.append('#%d %d%%\n' % (t, st3))
                if n4 != st4:
                    st4 = n4
                    buf.append('#%d %d&\n' % (t, st4))
            if len(buf) >= 200000:
                f.write(''.join(buf))
                buf = []
            t += half
        while ai < n_ev:                              # остаток (вне горизонта)
            ts, vals = ev[ai]
            for ch in ADC_SIG:
                if ch in vals:
                    buf.append('#%d r%.1f %s\n' % (int(ts * 1e6), vals[ch], ADC_IDS[ch]))
            ai += 1
        # финальная метка: simavr останавливается на последнем событии
        fs = lv if static_door else state
        f3, f4 = (st3, st4) if seg is not None else (fs, fs)
        buf.append('#%d %s%%\n#%d %s&\n' % (t_end, f3, t_end, f4))
        f.write(''.join(buf))
    return path


# ------------------------------------------------------------------ simavr
class Sim:
    def __init__(self, in_vcd=None, out_vcd=None, port=1234, verbose=1,
                 hexpath=HEX, logpath=None, wait=1.5):
        a = [SIMEXE, '-m', 'atmega16', '-f', str(F_CPU), '-g', str(port)]
        if in_vcd:
            a += ['-i', in_vcd]
        if out_vcd:
            a += ['-o', out_vcd]
        for _ in range(verbose):
            a.append('-v')
        a.append(hexpath)
        self.logpath = logpath or os.path.join(RDIR, 'simavr.log')
        self.logf = open(self.logpath, 'w')
        self.cmdline = a
        self.p = subprocess.Popen(a, cwd=ROOT, stdout=self.logf, stderr=subprocess.STDOUT)
        time.sleep(wait)

    def alive(self):
        return self.p.poll() is None

    def log(self):
        try:
            self.logf.flush()
            with open(self.logpath, 'r', errors='replace') as f:
                return f.read()
        except Exception:
            return ''

    def kill(self):
        try:
            self.p.kill()
        except Exception:
            pass
        try:
            self.logf.close()
        except Exception:
            pass


# ------------------------------------------------------------------ avr-gdb
class Gdb:
    def __init__(self, port=1234, elf=ELF, wait=1.0):
        self.seq = 0
        self.buf = []
        self.lock = threading.Lock()
        self.p = subprocess.Popen([GDBEXE, '-q'], cwd=ROOT,
                                  stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                  stderr=subprocess.STDOUT, text=True, bufsize=1)
        threading.Thread(target=self._rd, daemon=True).start()
        for c in ('set confirm off', 'set pagination off', 'set height 0',
                  'set width 0', 'set print elements 0', 'set remotetimeout 120'):
            self.send(c)
        self.send('file ' + elf)
        self.send('target remote :%d' % port)
        time.sleep(wait)

    def _rd(self):
        try:
            for line in self.p.stdout:
                with self.lock:
                    self.buf.append(line)
        except Exception:
            pass

    def send(self, c):
        self.p.stdin.write(c + '\n')
        self.p.stdin.flush()

    def text(self):
        with self.lock:
            return ''.join(self.buf)

    def cmd(self, c, timeout=3600):
        """Отправляет команду и ждёт её вывода (синхронизация через printf-метку)."""
        with self.lock:
            self.buf = []
        self.send(c)
        self.seq += 1
        tok = 'SYNC%05d' % self.seq
        self.send('printf "%s\\n"' % tok)
        t0 = time.time()
        while True:
            txt = self.text()
            if tok in txt:
                return txt
            if time.time() - t0 > timeout:
                raise RuntimeError('gdb timeout (%s), last:\n%s' % (c, txt[-2000:]))
            time.sleep(0.01)

    def hbreak(self, addr):
        return self.cmd('hbreak *0x%04x' % addr)

    def ticks(self, n):
        """Проход ровно n тиков TIMER2_OVF (останов на входе в ISR)."""
        if n < 1:
            return
        if n > 1:
            self.cmd('ignore 1 %d' % (n - 1))
        self.cmd('continue')

    def dump(self, addr, n):
        """Читает n байт, начиная с адреса ДАННЫХ addr -> список int.

        Адрес данных = адрес I/O + 0x20 либо адрес SRAM (для SRAM совпадает).
        """
        out = self.cmd('x/%dxb 0x%08x' % (n, 0x800000 + addr))
        vals = []
        for line in out.replace('(gdb) ', '').splitlines():
            line = line.strip()
            if not line.startswith('0x') or ':' not in line:
                continue
            after = line.split(':', 1)[1]
            for m in re.findall(r'0x([0-9a-f]{1,2})(?![0-9a-f])', after):
                vals.append(int(m, 16))
        if len(vals) != n:
            raise RuntimeError('dump 0x%04x: got %d of %d bytes' % (addr, len(vals), n))
        return vals

    def io(self):
        """Словарь I/O-регистров 0x00..0x3F по их I/O-адресам."""
        b = self.dump(0x20, 64)
        return {i: b[i] for i in range(len(b))}

    def sram(self, addr, n):
        """Словарь SRAM по адресам (SRAM-адрес = адрес данных)."""
        b = self.dump(addr, n)
        return {addr + i: b[i] for i in range(len(b))}

    def interrupt(self, wait=0.6):
        """Ctrl-C: прервать выполняющуюся цель (после таймаута continue).

        Возвращает True, если удалось снова получить приглашение gdb.
        """
        try:
            self.p.stdin.write('\x03')
            self.p.stdin.flush()
        except Exception:
            return False
        time.sleep(wait)
        try:
            self.cmd('printf "INT\\n"', timeout=5)
            return True
        except RuntimeError:
            return False

    def quit(self):
        try:
            self.send('detach')
            time.sleep(0.2)
            self.send('quit')
            time.sleep(0.3)
            self.p.kill()
        except Exception:
            pass


# ------------------------------------------------------------------ адреса
SRAM_LO, SRAM_N = 0x00A0, 416        # 0x00A0..0x023F — все рабочие переменные
IO_LO, IO_N = 0x0000, 64             # I/O 0x00..0x3F — GPIO, АЦП, таймеры

# Имена ключевых переменных (SRAM) для отчётов
VAR = {
    0x00BD: 'state_flags',
    0x00BE: 'mode_flags?',
    0x00C0: 'sensor_status',
    0x00C1: 'ff_temp_set',
    0x00C2: 'ff_temp_val',
    0x00C3: 'frz_temp_set',
    0x00C4: 'frz_temp_val',
    0x00C5: 'comp_flags',
    0x00C6: '?C6',
    0x00CB: 'defrost_retry_cnt',
    0x00CC: 'cfg_val_19',
    0x00CD: 'defrost_counter',
    0x00CE: 'mode_state',
    0x00CF: 'alarm_flags',
    0x01A3: 'eeprom_magic',
    0x01A4: 'adc_last(ADCH)',
    0x01AC: 'adc_ch_idx',
    0x01BC: 'door_flags',
    0x01C1: 'timer_flags',
    0x01C2: 'mode_hold_tick',
    0x01CF: 'btn_hold_tick',
    0x01F6: 'net_cnt_PD4',
    0x01F7: 'net_cnt_PD3',
    0x01F9: '?F9',
}


def hexs(b):
    return ''.join('%02X' % x for x in b)


def unhex(s):
    return [int(s[i:i + 2], 16) for i in range(0, len(s), 2)]
