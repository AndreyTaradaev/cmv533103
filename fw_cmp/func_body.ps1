param(
  [string]$objdump = 'd:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin\avr-objdump.exe',
  [string]$a,
  [string]$b,
  [string[]]$funcs = @('__vector_11'),
  [int]$around = -1,
  [int]$context = 4
)
$ErrorActionPreference = 'Stop'

function Body([string]$elf, [string]$name) {
  $out = New-Object System.Collections.ArrayList
  $cur = $null
  foreach ($l in (& $objdump -d --no-show-raw-insn $elf)) {
    if ($l -match '^([0-9a-f]{8}) <(.+)>:\s*$') {
      $nm = $Matches[2]
      if ($nm.StartsWith('.') -or $nm -match '^L[0-9]') { continue }   # .Loc.N / jump-table local labels: keep current function
      $cur = $nm
      continue
    }
    if ($l -match '^\s+([0-9a-f]+):\s+(\S+)\s*(.*)$') {
      if ($cur -eq $name) { [void]$out.Add(('{0} {1}{2}' -f $Matches[2], ($Matches[3] -replace '0x[0-9a-f]+','A'), '')) }
    }
  }
  return $out
}

foreach ($fn in $funcs) {
  $x = @(Body $a $fn); $y = @(Body $b $fn)
  $n = [Math]::Min($x.Count, $y.Count)
  $first = -1
  for ($i = 0; $i -lt $n; $i++) { if ($x[$i] -ne $y[$i]) { $first = $i; break } }
  Write-Host ("=== {0}: A={1} lines, B={2} lines, first diff at #{3}" -f $fn, $x.Count, $y.Count, $first)
  if ($around -ge 0 -and $first -ge 0) {
    $lo = [Math]::Max(0, $first - $context); $hi = [Math]::Min($n - 1, $first + $context)
    for ($i = $lo; $i -le $hi; $i++) { Write-Host ("   A {0,-32} | B {1}" -f $x[$i], $y[$i]) }
  } else {
    $hi = [Math]::Min($n - 1, 24)
    for ($i = 0; $i -le $hi; $i++) { Write-Host ("   A {0,-32} | B {1}" -f $x[$i], $y[$i]) }
  }
}
