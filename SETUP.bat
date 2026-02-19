@echo off
REM =====================================================
REM Mini CRM - Automatic Setup Script
REM =====================================================

echo.
echo ========================================
echo Mini CRM - Automatic Setup
echo ========================================
echo.

REM Check if XAMPP is installed
if not exist "C:\xampp\htdocs" (
    echo [!] XAMPP not found at C:\xampp\htdocs
    echo [*] Please install XAMPP first from https://www.apachefriends.org/
    echo [*] Then run this script again
    pause
    exit /b 1
)

echo [+] XAMPP found
echo.

REM Create htdocs mini_crm folder if it doesn't exist
if not exist "C:\xampp\htdocs\mini_crm" (
    echo [*] Creating mini_crm folder in htdocs...
    mkdir "C:\xampp\htdocs\mini_crm"
)

REM Copy all files from current location to htdocs
echo [*] Copying project files to C:\xampp\htdocs\mini_crm...
xcopy "%cd%" "C:\xampp\htdocs\mini_crm" /E /I /Y >nul 2>&1

if %ERRORLEVEL% equ 0 (
    echo [+] Files copied successfully
) else (
    echo [!] Error copying files
    pause
    exit /b 1
)

echo.
echo ========================================
echo Database Setup
echo ========================================
echo.

REM Check if MySQL is accessible
cd "C:\xampp"
mysql -u root -e "SELECT 1" >nul 2>&1

if %ERRORLEVEL% equ 0 (
    echo [+] MySQL is running
    echo [*] Setting up database...
    
    REM Import SQL schema
    mysql -u root < "C:\xampp\htdocs\mini_crm\config\schema.sql"
    
    if %ERRORLEVEL% equ 0 (
        echo [+] Database created successfully
    ) else (
        echo [!] Error creating database
        echo [*] You may need to manually run the SQL file
    )
) else (
    echo [!] MySQL is not running
    echo [*] Please start MySQL from XAMPP Control Panel
    echo [*] Then run this script again
    pause
    exit /b 1
)

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo [+] Application is ready to use!
echo.
echo Access your application at:
echo    Home Page: http://localhost/mini_crm/
echo    Admin Login: http://localhost/mini_crm/admin/login.php
echo.
echo Admin Credentials:
echo    Username: admin
echo    Password: password
echo.
echo [*] Opening application in browser...
echo.

timeout /t 3 /nobreak

REM Open in browser
start http://localhost/mini_crm/

echo.
echo [+] Done! Check your browser.
echo.
pause
