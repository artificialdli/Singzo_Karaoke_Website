@echo off
cd /d %~dp0

echo ========================================
echo  SINGZO KARAOKE - Local Development
echo ========================================
echo.

:: 1. Cek apakah MySQL sudah berjalan
echo [1/3] Memeriksa status MySQL...
"C:\xampp\mysql\bin\mysqladmin.exe" -u root ping 2>nul | find "alive" >nul
if errorlevel 1 (
    echo   MySQL belum berjalan. Menyalakan MySQL (XAMPP)...
    call "C:\xampp\mysql_start.bat"
    echo.
    echo   Menunggu MySQL siap (maksimal 40 detik)...
    set /a attempts=0
:wait_mysql
    "C:\xampp\mysql\bin\mysqladmin.exe" -u root ping 2>nul | find "alive" >nul
    if errorlevel 1 (
        set /a attempts+=1
        if %attempts% geq 40 (
            echo   [!] MySQL belum siap setelah 40 detik.
            echo      Pastikan XAMPP Control Panel dibuka dan MySQL diklik Start.
            echo      Atau jalankan secara manual: C:\xampp\mysql_start.bat
            goto start_php
        )
        timeout /t 1 >nul
        goto wait_mysql
    )
    echo   [OK] MySQL siap.
) else (
    echo   [OK] MySQL sudah berjalan.
)
echo.

:: 2. Jalankan PHP built-in server
:start_php
echo [2/3] Menjalankan PHP built-in server pada http://localhost:6000
echo   Folder root: %~dp0
echo   Buka browser: http://localhost:6000
echo.
echo   (Tekan Ctrl+C untuk menghentikan server)
echo.

php -S localhost:6000

pause