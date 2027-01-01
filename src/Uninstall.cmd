@echo off
setlocal
chcp 65001 >nul
set "PY=D:\AData\ComfyUI_windows_portable\python_embeded\python.exe"
if not exist "%PY%" set "PY=%~dp0..\python_embeded\python.exe"
if not exist "%PY%" set "PY=python"
"%PY%" -I -B -X utf8 "%~dp0setup_lm.py" --uninstall
set "CODE=%errorlevel%"
if not "%CODE%"=="0" echo Setup was not completed. See README.md for manual installation.
pause
exit /b %CODE%
