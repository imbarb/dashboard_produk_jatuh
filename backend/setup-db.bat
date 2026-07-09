@echo off
echo ============================================
echo Setup Database Dashboard Produk Jatuh
echo ============================================
echo.

set /p DB_USER="Masukkan username PostgreSQL (default: postgres): "
if "%DB_USER%"=="" set DB_USER=postgres

set /p DB_NAME="Masukkan nama database (default: dashboard_produk_jatuh): "
if "%DB_NAME%"=="" set DB_NAME=dashboard_produk_jatuh

echo.
echo Membuat database %DB_NAME%...
psql -U %DB_USER% -c "CREATE DATABASE %DB_NAME%;" 2>nul

echo Mengimport schema dan data...
psql -U %DB_USER% -d %DB_NAME% -f database\init.sql

echo.
echo ============================================
echo Setup selesai!
echo Database: %DB_NAME%
echo ============================================
pause
