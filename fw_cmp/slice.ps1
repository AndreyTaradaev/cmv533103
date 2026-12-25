param(
  [string]$objdump = 'd:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin\avr-objdump.exe',
  [string]$a,
  [string]$b,
  [string]$func = 'main',
  [int]$start = 0,
  [int]$count = 20
)
$ErrorActionPreference = 'Stop'

function Body([string]$elf, [string]$name) {
  $out = New-Object System.Collections.ArrayList
  $cur = $null
  foreach ($l in (& $objdump -d --no-show-raw-insn $elf)) {
    if ($l -match '^([0-9a-f]{8}) <(.+)>:\s*$') {
      $nm = $Matches[2]
      if ($nm.StartsWith('.') -or $nm -match '^L[0-9]') { continue }
      $cur = $nm
      continue
    }
    if ($l -match '^\s+([0-9a-f]+):\s+(\S+)\s*(.*)$') {
      if ($cur -eq $name) { [void]$out.Add(('{0} {1}' -f $Matches[2], ($Matches[3] -replace '0x[0-9a-f]+','A'))) }
    }
  }
  return $out
}

$x = @(Body $a $func); $y = @(Body $b $func)
Write-Host ("=== {0}: A={1} lines, B={2} lines, slice {3}..{4}" -f $func, $x.Count, $y.Count, $start, ($start + $count - 1))
for ($i = $start; $i -lt $start + $count; $i++) {
  $la = if ($i -lt $x.Count) { $x[$i] } else { '' }
  $lb = if ($i -lt $y.Count) { $y[$i] } else { '' }
  $mark = if ($la -eq $lb) { ' ' } else { '*' }
  Write-Host ("{0} {1,4} A {2,-34} | B {3}" -f $mark, $i, $la, $lb)
}
