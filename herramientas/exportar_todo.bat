@echo off
REM ============================================================
REM  Exporta Hora Dorada en sus dos formatos: Windows (.exe) y Web.
REM  Uselo despues de cambiar las fotos del equipo o cualquier cosa
REM  del juego, para regenerar los entregables.
REM ============================================================
setlocal
set GODOT="C:\Users\proce\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe"
cd /d "%~dp0\.."

echo.
echo [1/3] Importando recursos (fotos, sprites, sonidos)...
%GODOT% --headless --import --quit

echo.
echo [2/3] Exportando Windows  ->  build\HoraDorada.exe
if not exist build mkdir build
%GODOT% --headless --export-release "Windows" "build\HoraDorada.exe"

echo.
echo [3/3] Exportando Web  ->  build\web\index.html
if not exist build\web mkdir build\web
%GODOT% --headless --export-release "Web" "build\web\index.html"

echo.
echo ============================================================
echo  Listo.
echo    - Windows:  build\HoraDorada.exe
echo    - Web:      build\web\index.html  (abralo con un servidor local,
echo                no con doble clic:  python -m http.server 8000)
echo ============================================================
pause
