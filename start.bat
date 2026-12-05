@echo off
cd /d %~dp0

echo ========================================
echo  SINGZO KARAOKE - Local Development
echo ========================================
echo.

:: 1. Nyalakan MySQL dari XAMPP
echo [1/3] Menyalakan MySQL (XAMPP)...
start "" "C:\xampp\mysql_start.bat"

:: Tunggu MySQL siap (maksimal 30 detik)
echo   Menunggu MySQL siap...
set /a attempts=0
:wait_mysql
"C:\xampp\mysql\bin\mysqladmin.exe" -u root ping 2>nul | find "alive" >nul
if errorlevel 1 (
    set /a attempts+=1
    if %attempts% geq 30 (
        echo   [!] MySQL belum siap setelah 30 detik. Pastikan XAMPP MySQL berjalan.
        goto start_php
    )
    timeout /t 1 >nul
    goto wait_mysql
)
echo   [OK] MySQL siap.
echo.

:: 2. Jalankan PHP built-in server
:start_php
echo [2/3] Menjalankan PHP built-in server pada http://localhost:6000
echo   Folder root: %~dp0
echo.

php -S localhost:6000

pause