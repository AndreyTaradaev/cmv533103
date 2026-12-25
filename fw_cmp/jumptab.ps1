param([string]$s)
$ErrorActionPreference = 'Stop'

function TableOf([string]$tag) {
  $dir = (Get-ChildItem "$s\build_$tag" -Directory | Where-Object { $_.Name -match '^1_' })[0].FullName
  $dump = Join-Path $dir 'dump.asm'
  $bin = [IO.File]::ReadAllBytes((Join-Path $dir 'main_rebuilt_flash.bin'))
  $addr = $null; $cur = $null; $jmp = $null
  foreach ($l in (Get-Content $dump)) {
    if ($l -match '^([0-9a-f]{8}) <(.+)>:') {
      $nm = $Matches[2]
      if ($nm -notmatch '^[.L]') { $cur = $nm }
      continue
    }
    if ($cur -eq 'main') {
      if ($l -match '^\s+([0-9a-f]+):' ) {
        $thisAddr = [Convert]::ToInt32($Matches[1], 16)
        if ($l -match '<__tablejump2__>') { $jmp = $thisAddr; break }
      }
    }
  }
  if ($tag -match '^730') { $addr = $jmp + 4 } else { $addr = 0x2bd4 }
  $tab = @()
  for ($i = 0; $i -lt 16; $i++) { $tab += ($bin[$addr + 2*$i] + 256 * $bin[$addr + 1 + 2*$i]) }
  return [pscustomobject]@{ tag = $tag; jmpAddr = $jmp; tabAddr = $addr; tab = $tab }
}

$r = @{}
foreach ($t in @('730_nolto','730_lto','850_nolto','850_lto')) { $r[$t] = TableOf $t }
foreach ($t in @('730_nolto','730_lto','850_nolto','850_lto')) {
  $o = $r[$t]
  Write-Host ("{0}: jmp __tablejump2__ @0x{1:X4}, table @0x{2:X4}: {3}" -f $t, $o.jmpAddr, $o.tabAddr, (($o.tab | ForEach-Object { '{0:X4}' -f $_ }) -join ' '))
}
foreach ($pair in @(@('730_nolto','850_nolto'), @('730_nolto','730_lto'), @('850_nolto','850_lto'), @('730_lto','850_lto'))) {
  $x = $r[$pair[0]].tab; $y = $r[$pair[1]].tab
  $d = @(); for ($i = 0; $i -lt 16; $i++) { if ($x[$i] -ne $y[$i]) { $d += ("#{0}: {1:X4}->{2:X4}" -f $i, $x[$i], $y[$i]) } }
  Write-Host ("   {0} vs {1}: differing entries {2}/16 {3}" -f $pair[0], $pair[1], $d.Count, ($d -join '; '))
}
