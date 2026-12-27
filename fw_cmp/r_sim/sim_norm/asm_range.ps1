param([string]$from, [string]$to, [int]$skip = 0)
# Печать участка dump_avr.asm между адресами (по 16-ричному адресу в начале строки)
$f = 'D:\Users\andrey\Documents\Arduino\avrdudeprog33\12\dump_avr.asm'
$lo = [Convert]::ToInt32($from, 16)
$hi = [Convert]::ToInt32($to, 16)
$out = @()
foreach ($ln in (Get-Content $f)) {
  if ($ln -match '^\s*([0-9a-fA-F]+):') {
    $a = [Convert]::ToInt32($Matches[1], 16)
    if ($a -ge $lo -and $a -le $hi) { $out += $ln }
  }
}
$out | Select-Object -Skip $skip
