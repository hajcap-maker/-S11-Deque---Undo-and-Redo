@echo off
cd /d "%~dp0"
echo Iniciando Sistema Undo/Redo con Deque...
python main.py
if errorlevel 1 py main.py
pause
