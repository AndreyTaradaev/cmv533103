# Цепочка прогонов после правки таблицы сопоставления (27.12.2026)
$ErrorActionPreference = 'Continue'
Set-Location -Path $PSScriptRoot
Remove-Item -Force p19_after.log, p93_after.log, p19_after.err, p93_after.err -ErrorAction SilentlyContinue

"=== p19 (свободный прогон, 200 проб) ===" | Out-File -Encoding utf8 chain.log
& python p19_R_vs_recon.py 200 520 *> p19_after.log
"p19 exit=$LASTEXITCODE" | Out-File -Append -Encoding utf8 chain.log

"=== p93 (кнопочный тракт) ===" | Out-File -Append -Encoding utf8 chain.log
& python p93_btn.py *> p93_after.log
"p93 exit=$LASTEXITCODE" | Out-File -Append -Encoding utf8 chain.log
"ГОТОВО" | Out-File -Append -Encoding utf8 chain.log
