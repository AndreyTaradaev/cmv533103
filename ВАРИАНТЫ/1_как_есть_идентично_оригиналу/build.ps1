# build.ps1 -- CMV533103 (Alaska V0 R6) reconstruction, VARIANT 1 "as is" (identical to original)
#
# Usage (default behaviour is unchanged: first available toolchain = avr-gcc 7.3.0, no LTO):
#   powershell -File build.ps1                             -> main.elf/.hex/... in this folder
#   powershell -File build.ps1 -Lto                        -> same toolchain + -flto
#   (avr-gcc 8.5.0 is disabled: only avr-gcc 7.3.0 is used)
#   powershell -File build.ps1 -Lto -OutDir lto
#                                                          -> artifacts go to .\lto (nothing is overwritten)
#
# Note on -Lto: for this project (single translation unit) -flto changes only the layout
# (order of functions and of .data items); sizes and instruction sequences stay identical.
# See the report SBORKA_s_flto_i_avr-gcc-8.5.0.md in the VARYANTY folder (one level up:
# ..\SBORKA_s_flto_i_avr-gcc-8.5.0.md).
param(
  [string]$Toolchain = 'auto',
  [switch]$Lto,
  [string]$OutDir = '.'
)
$ErrorActionPreference = 'Stop'

$cands = @(
  'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin',
  'D:\Users\andrey\Documents\Arduino\7.3.0-atmel3.6.1-arduino7\bin'
  # (avr-gcc 8.5.0 excluded -- builds use avr-gcc 7.3.0 only)
)
$avail = $cands | Where-Object { Test-Path (Join-Path $_ 'avr-gcc.exe') }
if ($Toolchain -eq 'auto') {
  $tc = $avail | Select-Object -First 1
} else {
  if (Test-Path (Join-Path $Toolchain 'avr-gcc.exe')) { $tc = $Toolchain }
  else { $tc = $avail | Where-Object { $_ -like "*$Toolchain*" } | Select-Object -First 1 }
}
if (-not $tc) { throw "avr-gcc not found (requested: $Toolchain)" }; if ($tc -match '8\.5\.0') { throw "avr-gcc 8.5.0 is disabled; use only 7.3.0 (got: $tc)" }
Write-Host "toolchain: $tc"

$cflags = @('-mmcu=atmega16', '-DF_CPU=4000000UL', '-Os', '-Wall')
if ($Lto) { $cflags += '-flto' }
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
  # avr-size --mcu=atmega16 is unsupported by binutils 2.40 -> fall back to section sizes
  $hasMcu = ((& "$tc\avr-size.exe" --help) -join "`n") -match "--mcu"
  if ($hasMcu) {
    & "$tc\avr-size.exe" --mcu=atmega16 --format=avr $elf
  } else {
    (& "$tc\avr-size.exe" -A $elf) | Where-Object { $_ -match "^\s*\.(text|data|bss)\s" }
  }
} finally {
  Pop-Location
}

$len = (Get-Item $bin).Length
$sha = (Get-FileHash $bin -Algorithm SHA256).Hash
Write-Host ("flash binary: {0} bytes, SHA256 {1}" -f $len, $sha)
Write-Host ("output dir: {0}" -f $OutDir)
