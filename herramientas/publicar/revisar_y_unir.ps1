# Termina los PR de la beta con la cuenta de Joel:
#   1) aprueba los PR de Jorge (#14 y #15) con comentarios en líneas del código,
#   2) une a main en orden #14, #15 y #13,
#   3) cierra las 10 tarjetas indicando el PR que las resolvió (GitHub no entiende "Cierra #n" en español).
# Se corre desde la carpeta del proyecto:
#   powershell -ExecutionPolicy Bypass -File herramientas\publicar\revisar_y_unir.ps1
# Se puede volver a correr: lo que ya está hecho lo salta.

$ErrorActionPreference = "Continue"
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$repo = "joeljorex/hora-dorada-godot"
function Paso($t) { Write-Host ""; Write-Host "== $t" -ForegroundColor Yellow }
function Revisar($t) { if ($LASTEXITCODE -ne 0) { Write-Host "Falló: $t (código $LASTEXITCODE)" -ForegroundColor Red; exit 1 } }

Paso "1/3 Aprobar los PR de Jorge"
foreach ($n in 14, 15) {
    $estados = @(gh api "repos/$repo/pulls/$n/reviews" --jq '.[].state')
    if ($estados -contains 'APPROVED') { Write-Host "#$n ya estaba aprobado"; continue }
    gh api -X POST "repos/$repo/pulls/$n/reviews" --input "$PSScriptRoot\revision_$n.json" | Out-Null
    Revisar "aprobar el PR #$n"
    Write-Host "#$n aprobado con comentarios"
}

Paso "2/3 Unir a main en orden"
foreach ($n in 14, 15, 13) {
    $estado = gh pr view $n --repo $repo --json state --jq '.state'
    if ($estado -eq 'MERGED') { Write-Host "#$n ya estaba unido"; continue }
    $ok = $false
    for ($i = 1; $i -le 6 -and -not $ok; $i++) {
        gh pr merge $n --repo $repo --merge
        if ($LASTEXITCODE -eq 0) { $ok = $true } else { Write-Host "Reintentando en 5 s..."; Start-Sleep -Seconds 5 }
    }
    if (-not $ok) { Write-Host "Falló: unir el PR #$n" -ForegroundColor Red; exit 1 }
    Write-Host "#$n unido a main"
}

Paso "3/3 Cerrar las tarjetas"
$resuelta = @{ 1 = 11; 2 = 11; 3 = 11; 4 = 14; 5 = 15; 6 = 15; 7 = 12; 8 = 13; 9 = 13; 10 = 13 }
foreach ($t in 1..10) {
    $estado = gh issue view $t --repo $repo --json state --jq '.state'
    if ($estado -ne 'OPEN') { Write-Host "#$t ya estaba cerrada"; continue }
    gh issue close $t --repo $repo --reason completed --comment "Resuelta en el PR #$($resuelta[$t]), que ya está en main."
    Revisar "cerrar la tarjeta #$t"
}

Paso "Listo"
gh pr list --repo $repo --state all
Write-Host ""
Write-Host "Repositorio: https://github.com/$repo"
