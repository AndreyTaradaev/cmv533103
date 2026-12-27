param([string]$Addr = '2520', [int]$Count = 60, [string]$File = 'R_full.dis')
# Показ блока дизассемблера от адреса: show.ps1 2520 60 [file]
$path = Join-Path (Split-Path -Parent $PSCommandPath) $File
$L = [IO.File]::ReadAllLines($path)
$target = [Convert]::ToInt32($Addr, 16)
$st = -1
for ($a = 0; $a -lt 12 -and $st -lt 0; $a++) {
  $pats = @(('{0:x4}:' -f ($target - $a)), ('{0:x}:' -f ($target - $a)))
  for ($i = 0; $i -lt $L.Count; $i++) {
    $t = $L[$i].TrimStart()
    foreach ($p in $pats) { if ($t.StartsWith($p)) { $st = $i; break } }
    if ($st -ge 0) { break }
  }
}
if ($st -lt 0) { Write-Output ("addr {0:x4} not found" -f $target); exit 1 }
$en = [Math]::Min($st + $Count - 1, $L.Count - 1)
for ($k = $st; $k -le $en; $k++) { $L[$k] }
Write-Output ("--- lines {0}..{1} of {2} ---" -f ($st + 1), ($en + 1), $L.Count)
