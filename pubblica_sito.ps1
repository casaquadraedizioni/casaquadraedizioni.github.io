# Pubblica il sito casaquadraedizioni.it su GitHub Pages.
# Copia i file pubblici di questa cartella nella copia di lavoro locale (fuori da Google Drive),
# poi fa commit e push sul repository casaquadraedizioni/casaquadraedizioni.github.io.
# Uso:  powershell -ExecutionPolicy Bypass -File pubblica_sito.ps1 "messaggio del commit"
param([string]$Messaggio = "Aggiornamento del sito")

$ErrorActionPreference = "Stop"
$Sorgente = $PSScriptRoot
$Lavoro   = Join-Path $env:USERPROFILE "casaquadraedizioni-sito"
$Remoto   = "https://github.com/casaquadraedizioni/casaquadraedizioni.github.io.git"

if (-not (Test-Path (Join-Path $Lavoro ".git"))) {
    New-Item -ItemType Directory -Force $Lavoro | Out-Null
    git -C $Lavoro init -b main | Out-Null
    git -C $Lavoro config user.name  "Casa Quadra Edizioni"
    git -C $Lavoro config user.email "casaquadraedizioni@users.noreply.github.com"
    git -C $Lavoro remote add origin $Remoto
}

# Specchio dei file pubblici: esclusi note interne, anteprime e questo script.
robocopy $Sorgente $Lavoro /MIR /XD .git _anteprime _email/XF memory.md diario.md *.ps1 desktop.ini /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw "Copia dei file non riuscita (robocopy $LASTEXITCODE)" }

git -C $Lavoro -c core.autocrlf=false add -A
git -C $Lavoro diff --cached --quiet
if ($LASTEXITCODE -ne 0) { git -C $Lavoro commit -m $Messaggio | Out-Null }

# Invia anche i commit rimasti in sospeso da un push non riuscito.
git -C $Lavoro push -u origin main
if ($LASTEXITCODE -ne 0) { throw "Invio a GitHub non riuscito: il sito NON è stato aggiornato." }
Write-Output "Pubblicato. Il sito si aggiorna in 1-2 minuti: https://casaquadraedizioni.it/"
