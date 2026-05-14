@echo off
cd /d "%~dp0"
echo Ejecutando pruebas del proyecto...
python run_tests.py
if errorlevel 1 py run_tests.py
pause
