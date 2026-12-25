param(
  [string]$objdump = 'd:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin\avr-objdump.exe',
  [string]$a,
  [string]$b
)
$ErrorActionPreference = 'Stop'

function InstrMap([string]$elf, [string]$tool) {
  $map = @{}
  $cur = $null
  foreach ($l in (& $tool -d --no-show-raw-insn $elf)) {
    if ($l -match '^([0-9a-f]{8}) <(.+)>:\s*$') {
      $nm = $Matches[2]
      if ($nm.StartsWith('.') -or $nm -match '^L\d+\^') { continue }
      if (-not $map.ContainsKey($nm)) { $map[$nm] = New-Object System.Collections.ArrayList }
      $cur = $nm; continue
    }
    if ($cur -and $l -match '^\s+[0-9a-f]+:\s+(.+?)\s*$') {
      $t = $Matches[1]
      $t = ($t -replace ';.*$', '').Trim()          # drop symbol comments
      $t = $t -replace '0x[0-9a-f]+', 'A'           # normalize absolute addresses
      $t = $t -replace '\s+', ' '
      [void]$map[$cur].Add($t)
    }
  }
  return $map
}

$ma = InstrMap $a $objdump
$mb = InstrMap $b $objdump
$same = 0; $diff = 0
foreach ($k in $ma.Keys) {
  if (-not $mb.ContainsKey($k)) { continue }
  $x = $ma[$k].ToArray(); $y = $mb[$k].ToArray()
  $eq = ($x.Length -eq $y.Length)
  if ($eq) { for ($i = 0; $i -lt $x.Length; $i++) { if ($x[$i] -ne $y[$i]) { $eq = $false; break } } }
  if ($eq) { $same++ } else {
    $diff++
    $n = [Math]::Min($x.Length, $y.Length); $k0 = -1
    for ($i = 0; $i -lt $n; $i++) { if ($x[$i] -ne $y[$i]) { $k0 = $i; break } }
    Write-Host ("   {0,-22} {1} vs {2} instr; first difference #{3}: '{4}' vs '{5}'" -f $k, $x.Length, $y.Length, $k0, $(if($k0 -ge 0){$x[$k0]}else{'-'}), $(if($k0 -ge 0){$y[$k0]}else{'-'}))
  }
}
Write-Host ("A = {0} | B = {1}" -f $a, $b)
Write-Host ("functions fully identical (addresses normalized): {0}, differing: {1}" -f $same, $diff)
