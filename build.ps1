# build.ps1 -- CMV533103 (Alaska V0 R6) reconstruction -- ROOT build (12\main.c)
#
# Usage:
#   .\build.ps1                     -> main.elf/.hex/.bin/.asm in this folder
#   .\build.ps1 -Lto                -> same toolchain + -flto
#   .\build.ps1 -OutDir out         -> artifacts go to .\out (nothing is overwritten)
#
# Toolchain: ONLY avr-gcc 7.3.0 (atmel3.6.1-arduino7). avr-gcc 8.5.0 is disabled.
#
# IMPORTANT: the build MUST pass -Wl,--section-start=.osccal=0x3FF0.
# main.c keeps the internal-RC calibration byte (0xAC) in section .osccal and
# OSCCAL is read from Flash[0x3FF0] exactly like the original (R @0x54:
# ldi r30,0xF0 / ldi r31,0x3F / lpm r16,Z+ / out 0x31,r16).
# Without the linker flag the byte lands elsewhere and OSCCAL would read 0xFF.
param(
  [switch]$Lto,
  [string]$OutDir = '.'
)
$ErrorActionPreference = 'Stop'

$cands = @(
  'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin',
  'D:\Users\andrey\Documents\Arduino\7.3.0-atmel3.6.1-arduino7\bin'
)
$avail = $cands | Where-Object { Test-Path (Join-Path $_ 'avr-gcc.exe') }
$tc = $avail | Select-Object -First 1
if (-not $tc) { throw "avr-gcc 7.3.0 (atmel3.6.1-arduino7) not found" }
if ($tc -match '8\.5\.0') { throw "avr-gcc 8.5.0 is disabled; use only 7.3.0 (got: $tc)" }
Write-Host "toolchain: $tc"

$cflags = @('-mmcu=atmega16', '-DF_CPU=4000000UL', '-Os', '-Wall')
if ($Lto) { $cflags += '-flto' }
$cflags += '-Wl,--section-start=.osccal=0x3FF0'
Write-Host ("flags: {0}" -f ($cflags -join ' '))

$d = Split-Path -Parent $MyInvocation.MyCommand.Path
$out = if ([IO.Path]::IsPathRooted($OutDir)) { $OutDir } else { Join-Path $d $OutDir }
if (-not (Test-Path $out)) { New-Item -ItemType Directory -Force -Path $out | Out-Null }
$elf = Join-Path $out 'main.elf'
$hex = Join-Path $out 'main.hex'
$bin = Join-Path $out 'main_rebuilt_flash.bin'
$dmp = Join-Path $out 'main_rebuilt_dump.asm'

Push-Location $d
try {
  & "$tc\avr-gcc.exe"     $cflags -o $elf main.c
  if ($LASTEXITCODE -ne 0) { throw "avr-gcc failed: $LASTEXITCODE" }
  & "$tc\avr-objcopy.exe" -O ihex -R .eeprom $elf $hex
  & "$tc\avr-objcopy.exe" -O binary --gap-fill 0xFF -R .eeprom -R .fuse -R .lock -R .signature $elf $bin
  & "$tc\avr-objdump.exe" -d -S $elf > $dmp
  $hasMcu = ((& "$tc\avr-size.exe" --help) -join "`n") -match "--mcu"
  if ($hasMcu) {
    & "$tc\avr-size.exe" --mcu=atmega16 --format=avr $elf
  } else {
    (& "$tc\avr-size.exe" -A $elf) | Where-Object { $_ -match "^\s*\.(text|data|bss|osccal)\s" }
  }
} finally {
  Pop-Location
}

$len = (Get-Item $bin).Length
$sha = (Get-FileHash $bin -Algorithm SHA256).Hash
$osccal = ([IO.File]::ReadAllBytes($bin))[0x3FF0]
Write-Host ("flash binary: {0} bytes, SHA256 {1}" -f $len, $sha)
Write-Host ("OSCCAL byte @0x3FF0 = 0x{0:X2} (expected 0xAC)" -f $osccal)
Write-Host ("output dir: {0}" -f $OutDir)
