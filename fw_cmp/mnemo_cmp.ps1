param(
  [string]$objdump = 'd:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin\avr-objdump.exe',
  [string]$a,
  [string]$b
)
$ErrorActionPreference = 'Stop'

function MnemoMap([string]$elf, [string]$tool) {
  $map = @{}
  $inputs = & $tool -d --no-show-raw-insn $elf
  $cur = $null
  foreach ($l in $inputs) {
    if ($l -match '^([0-9a-f]{8}) <(.+)>:\s*$') {
      $nm = $Matches[2]
      if ($nm.StartsWith('.') -or $nm -like 'L*^?') { continue }
      if (-not $map.ContainsKey($nm)) { $cur = $nm; $map[$nm] = New-Object System.Collections.ArrayList }
      else { $cur = $nm }
      continue
    }
    if ($cur -and $l -match '^\s+[0-9a-f]+:\s+(\S+)') { [void]$map[$cur].Add($Matches[1]) }
  }
  return $map
}

$ma = MnemoMap $a $objdump
$mb = MnemoMap $b $objdump
Write-Host ("A = {0}: {1} funcs" -f (Split-Path (Split-Path $a -Parent) -Leaf), $ma.Count)
Write-Host ("B = {0}: {1} funcs" -f (Split-Path (Split-Path $b -Parent) -Leaf), $mb.Count)
$same = 0; $diff = 0
foreach ($k in $ma.Keys) {
  if (-not $mb.ContainsKey($k)) { Write-Host ("   {0}: missing in B" -f $k); continue }
  $x = $ma[$k].ToArray(); $y = $mb[$k].ToArray()
  $lenEq = ($x.Length -eq $y.Length)
  $seqEq = $lenEq
  if ($seqEq) { for ($i = 0; $i -lt $x.Length; $i++) { if ($x[$i] -ne $y[$i]) { $seqEq = $false; break } } }
  if ($seqEq) { $same++ } else {
    $diff++
    $firstk = -1
    $n = [Math]::Min($x.Length, $y.Length)
    for ($i = 0; $i -lt $n; $i++) { if ($x[$i] -ne $y[$i]) { $firstk = $i; break } }
    Write-Host ("   {0,-24} instructions {1} vs {2}, first mnemonic mismatch at #{3}: {4} vs {5}" -f $k, $x.Length, $y.Length, $firstk, $(if($firstk -ge 0){$x[$firstk]}else{'-'}), $(if($firstk -ge 0){$y[$firstk]}else{'-'}))
  }
}
Write-Host ("identical mnemonic sequences: {0} of {1} common functions" -f $same, $ma.Count)
