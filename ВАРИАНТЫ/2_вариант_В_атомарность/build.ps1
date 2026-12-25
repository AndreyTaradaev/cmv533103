# build.ps1 -- CMV533103 (Alaska V0 R6) reconstruction, VARIANT V (atomicity patch)
# Toolchain: avr-gcc 7.3.0 (Atmel/Arduino package). Run: powershell -File build.ps1
$ErrorActionPreference = 'Stop'

$cands = @(
  'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin',
  'D:\Users\andrey\Documents\Arduino\7.3.0-atmel3.6.1-arduino7\bin',
  'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin'
)
$tc = $cands | Where-Object { Test-Path (Join-Path $_ 'avr-gcc.exe') } | Select-Object -First 1
if (-not $tc) { throw 'avr-gcc not found' }
Write-Host "toolchain: $tc"

$d = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $d
try {
  & "$tc\avr-gcc.exe"    -mmcu=atmega16 -DF_CPU=4000000UL -Os -Wall -o main.elf main.c
  if ($LASTEXITCODE -ne 0) { throw "avr-gcc failed: $LASTEXITCODE" }
  & "$tc\avr-objcopy.exe" -O ihex -R .eeprom main.elf main.hex
  & "$tc\avr-objcopy.exe" -O binary -R .eeprom -R .fuse -R .lock -R .signature main.elf main_rebuilt_flash.bin
  & "$tc\avr-objdump.exe" -d -S main.elf > main_rebuilt_dump.asm
  & "$tc\avr-size.exe"    --mcu=atmega16 --format=avr main.elf
} finally {
  Pop-Location
}
