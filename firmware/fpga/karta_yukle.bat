@echo off
call C:\Efinity\2024.1\bin\setup.bat >nul
python C:\Efinity\2024.1\pgm\bin\efx_pgm\ftdi_program.py "%~dp0outflow\v2.bit" -m jtag
pause
