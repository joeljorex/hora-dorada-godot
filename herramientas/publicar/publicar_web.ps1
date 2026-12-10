# ============================================================
#  Publica la version Web (build/web) en la rama gh-pages
#  del repositorio joeljorex/hora-dorada-godot.
#  Luego, en GitHub: Settings -> Pages -> Source: rama "gh-pages" / (root).
#  Queda jugable en https://joeljorex.github.io/hora-dorada-godot/
#
#  Uso (desde cualquier lado):
#     powershell -ExecutionPolicy Bypass -File herramientas\publicar\publicar_web.ps1
# ============================================================
$ErrorActionPreference = "Stop"
$repo = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$web  = Join-Path $repo "build\web"

if (-not (Test-Path (Join-Path $web "index.html"))) {
    Write-Host "No encuentro build\web\index.html. Primero exporta la Web con herramientas\exportar_todo.bat" -ForegroundColor Red
    exit 1
}

$wt = Join-Path $env:TEMP "hd_ghpages"
git -C $repo worktree remove --force $wt 2>$null | Out-Null
if (Test-Path $wt) { Remove-Item $wt -Recurse -Force -ErrorAction SilentlyContinue }

Write-Host "Preparando la rama gh-pages..." -ForegroundColor Cyan
git -C $repo worktree add --force -B gh-pages $wt | Out-Null

# Vaciar el worktree (menos la carpeta .git) y copiar la Web.
Get-ChildItem $wt -Force | Where-Object { $_.Name -ne ".git" } | Remove-Item -Recurse -Force
Copy-Item (Join-Path $web "*") $wt -Recurse -Force
New-Item -ItemType File -Path (Join-Path $wt ".nojekyll") -Force | Out-Null

# Que la pagina abra el juego directo: si el index se llama distinto, se copia a index.html.
if (-not (Test-Path (Join-Path $wt "index.html"))) {
    $primero = Get-ChildItem $wt -Filter *.html | Select-Object -First 1
    if ($primero) { Copy-Item $primero.FullName (Join-Path $wt "index.html") -Force }
}

git -C $wt add -A
git -C $wt commit -m "Publica la version Web 1.0.0 en GitHub Pages" | Out-Null
Write-Host "Subiendo a origin/gh-pages..." -ForegroundColor Cyan
git -C $wt push -f origin gh-pages

git -C $repo worktree remove --force $wt | Out-Null
Write-Host ""
Write-Host "Listo. Si es la primera vez, activa Pages:" -ForegroundColor Green
Write-Host "  GitHub -> repo -> Settings -> Pages -> Source: Deploy from a branch -> gh-pages / (root)"
Write-Host "  Juego: https://joeljorex.github.io/hora-dorada-godot/"
