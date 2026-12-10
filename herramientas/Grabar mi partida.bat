@echo off
REM ============================================================
REM  Graba la partida de un integrante (video individual).
REM  Se abre el juego, la persona juega, y al cerrar la ventana
REM  queda el video en  build\video\partida_<nombre>.mp4
REM ============================================================
setlocal
cd /d "%~dp0\.."
set /p NOMBRE="Escribe tu nombre o iniciales y presiona Enter: "
py "herramientas\grabar_partida.py" "%NOMBRE%"
echo.
echo Tu video quedo en la carpeta build\video\
pause
