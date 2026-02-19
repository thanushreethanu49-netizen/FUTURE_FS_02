@echo off
REM =====================================================
REM Mini CRM - Automated Installer & Setup
REM =====================================================

echo.
echo ========================================
echo Mini CRM - Automated Installation
echo ========================================
echo.

REM Check if running as admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] This script requires Administrator privileges
    echo [*] Please right-click and select "Run as administrator"
    pause
    exit /b 1
)

echo [*] Checking for XAMPP installation...
if not exist "C:\xampp" (
    echo [!] XAMPP not found
    echo [*] Attempting to download XAMPP...
    
    REM Create download folder
    if not exist "%TEMP%\xampp_download" mkdir "%TEMP%\xampp_download"
    
    REM Download XAMPP (small lightweight version)
    echo [*] Downloading XAMPP 8.2 (this may take 2-3 minutes)...
    powershell -Command "try { Invoke-WebRequest -Uri 'https://sourceforge.net/projects/xampp/files/XAMPP%%20Windows/8.2.12/xampp-windows-x64-8.2.12-0-VS16-installer.exe/download' -OutFile '%TEMP%\xampp_download\xampp-installer.exe' -TimeoutSec 300 } catch { Write-Host 'Download failed. Please download manually from https://www.apachefriends.org/' }"
    
    if exist "%TEMP%\xampp_download\xampp-installer.exe" (
        echo [+] XAMPP downloaded successfully
        echo [*] Starting XAMPP installation...
        "%TEMP%\xampp_download\xampp-installer.exe"
    ) else (
        echo [!] Failed to download XAMPP
        echo [*] Please download manually:
        echo    https://www.apachefriends.org/download.html
        pause
        exit /b 1
    )
) else (
    echo [+] XAMPP found at C:\xampp
)

echo.
echo ========================================
echo Starting XAMPP Services
echo ========================================
echo.

REM Start Apache
echo [*] Starting Apache...
cd C:\xampp
apache_start.bat 2>nul

REM Start MySQL
echo [*] Starting MySQL...
mysql_start.bat 2>nul

timeout /t 3 /nobreak

echo [+] Services starting in background...
echo.

echo ========================================
echo Setting up Mini CRM Database
echo ========================================
echo.

REM Wait for MySQL to be ready
timeout /t 5 /nobreak

REM Create database
echo [*] Creating database...
mysql -u root -e "DROP DATABASE IF EXISTS mini_crm; CREATE DATABASE mini_crm;" 2>nul

REM Import schema
echo [*] Importing database schema...
mysql -u root mini_crm < "c:\Users\ashue\OneDrive\Desktop\FUTURE_INTERN_TASK02\mini_crm\config\schema.sql" 2>nul

if %errorlevel% equ 0 (
    echo [+] Database created successfully
) else (
    echo [!] Error creating database
    echo [*] You may need to manually run the schema
)

echo.
echo ========================================
echo Opening Mini CRM
echo ========================================
echo.
echo [*] Opening browser to http://localhost/mini_crm/
timeout /t 2 /nobreak

start http://localhost/mini_crm/

echo.
echo [+] Setup complete!
echo [+] Your Mini CRM is now accessible at:
echo    http://localhost/mini_crm/
echo.
echo Admin Login:
echo    Username: admin
echo    Password: password
echo.
pause
