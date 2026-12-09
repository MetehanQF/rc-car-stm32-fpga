@echo off
rem v2 bitstream'ini kartin SPI flash'ina yazar (kalici: guc kesilse de silinmez).
rem Kart her acilista flash'tan yuklenir, bilgisayar gerekmez.
rem Once derle.bat calismis olmali (outflow\v2.hex).
call C:\Efinity\2024.1\bin\setup.bat >nul
cd /d "%~dp0"
if not exist "outflow\v2.hex" (
    echo outflow\v2.hex yok. Once derle.bat calistirin.
    pause
    exit /b 1
)
echo Flash'a yaziliyor (SPI active, FT4232H kanal A)...
python C:\Efinity\2024.1\pgm\bin\efx_pgm\ftdi_program.py "outflow\v2.hex" -m active
if errorlevel 1 (
    echo.
    echo HATA: flash'a yazilamadi. Kart USB'ye takili mi? Efinity Programmer acik mi?
    echo Olmazsa: Efinity Programmer ^> "SPI Active using JTAG Bridge (new)" ^> outflow\v2.hex
) else (
    echo.
    echo Tamam. Kart flash'tan yeniden yuklendi. LED1 1 Hz yanip sonmeli.
)
pause
