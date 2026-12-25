param(
  [string]$nm = 'd:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin\avr-nm.exe',
  [string]$elfs = ''
)
$ErrorActionPreference = 'Stop'
if ($elfs -like '*;*') { $list = $elfs -split ';' } else { $list = @($elfs) }
$names = @(); $tbl = @{}; $tags = @()
foreach ($e in $list) {
  $p = Split-Path $e -Parent                 # <variant>
  $tag = (Split-Path (Split-Path $p -Parent) -Leaf) -replace '^build_', ''
  $tags += $tag
  foreach ($l in (& $nm --defined-only --print-size --numeric-sort $e)) {
    if ($l -match '^([0-9a-f]{8})\s+([0-9a-f]{8})\s+([TtWwDdBb])\s+(\S.*)$') {
      $n = $Matches[4].Trim()
      if (-not $names.Contains($n)) { $names += $n }
      $tbl[($tag + '|' + $n)] = ('{0}({1})' -f $Matches[1], [Convert]::ToInt32($Matches[2],16))
    }
  }
}
$hdr = 'symbol'.PadRight(24) + (($tags | ForEach-Object { $_.PadRight(18) }) -join '')
Write-Host $hdr
foreach ($n in $names) {
  $row = foreach ($t in $tags) { "$($tbl[($t + '|' + $n)])".PadRight(18) }
  Write-Host ($n.PadRight(24) + ($row -join ''))
}
