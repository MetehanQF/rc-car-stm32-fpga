@echo off
rem Kartin SPI flash'ini siler. Sonraki acilista FPGA bos gelir.
call C:\Efinity\2024.1\bin\setup.bat >nul
python C:\Efinity\2024.1\pgm\bin\efx_pgm\ftdi_program.py -m erase_flash
pause
