@echo off
cd /d %~dp0
echo Menjalankan server PHP pada http://localhost:6000
php -S localhost:6000
pause