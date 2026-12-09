@echo off
call C:\Efinity\2024.1\bin\setup.bat >nul
cd /d "%~dp0"
python C:\Efinity\2024.1\scripts\efx_run.py v2.xml
