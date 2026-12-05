@echo off
cd /d %~dp0

echo ========================================
echo  SINGZO KARAOKE - Local Development (Laragon)
echo ========================================
echo.

:: 1. Cek apakah MySQL (Laragon) sudah berjalan
echo [1/3] Memeriksa status MySQL...
"C:\laragon\bin\mysql\mysql-8.4.3-winx64\bin\mysqladmin.exe" -u root ping 2>nul | find "alive" >nul
if errorlevel 1 (
    echo   MySQL belum berjalan. Menyalakan MySQL via Laragon...
    start "" "C:\laragon\bin\mysql\mysql-8.4.3-winx64\bin\mysqld.exe" --defaults-file="C:\laragon\bin\mysql\mysql-8.4.3-winx64\my.ini"
    echo.
    echo   Menunggu MySQL siap (maksimal 40 detik)...
    set /a attempts=0
:wait_mysql
    "C:\laragon\bin\mysql\mysql-8.4.3-winx64\bin\mysqladmin.exe" -u root ping 2>nul | find "alive" >nul
    if errorlevel 1 (
        set /a attempts+=1
        if %attempts% geq 40 (
            echo   [!] MySQL belum siap setelah 40 detik.
            echo      Buka Laragon GUI dan klik Start pada MySQL.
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

:: 2. Jalankan PHP built-in server (Laragon PHP)
:start_php
echo [2/3] Menjalankan PHP built-in server pada http://localhost:6000
echo   Folder root: %~dp0
echo   Buka browser: http://localhost:6000
echo.
echo   (Tekan Ctrl+C untuk menghentikan server)
echo.

"C:\laragon\bin\php\php-8.3.30-Win32-vs16-x64\php.exe" -S localhost:6000

pause