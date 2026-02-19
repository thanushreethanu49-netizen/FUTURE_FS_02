#!/bin/bash
# =====================================================
# Mini CRM - Automatic Setup Script (Linux/Mac)
# =====================================================

echo ""
echo "========================================"
echo "Mini CRM - Automatic Setup"
echo "========================================"
echo ""

# Detect web root based on OS
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    WEBROOT="/var/www/html"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    WEBROOT="/Library/WebServer/Documents"
else
    echo "[!] Unsupported OS"
    exit 1
fi

# Check if Apache/Nginx is running
if ! pgrep -x "apache2" > /dev/null && ! pgrep -x "nginx" > /dev/null; then
    echo "[!] Web server (Apache/Nginx) is not running"
    echo "[*] Please start your web server first"
    exit 1
fi

echo "[+] Web server is running"
echo ""

# Create directory
echo "[*] Creating mini_crm folder..."
sudo mkdir -p "$WEBROOT/mini_crm"

# Copy files
echo "[*] Copying project files..."
sudo cp -r "$(pwd)"/* "$WEBROOT/mini_crm/"

# Set permissions
echo "[*] Setting directory permissions..."
sudo chown -R www-data:www-data "$WEBROOT/mini_crm/"
sudo chmod -R 755 "$WEBROOT/mini_crm/"

# Check MySQL/MariaDB
echo ""
echo "========================================"
echo "Database Setup"
echo "========================================"
echo ""

if command -v mysql &> /dev/null; then
    echo "[+] MySQL found"
    echo "[*] Setting up database..."
    
    # Import schema
    mysql -u root -p < "$WEBROOT/mini_crm/config/schema.sql"
    
    if [ $? -eq 0 ]; then
        echo "[+] Database created successfully"
    else
        echo "[!] Error creating database"
        echo "[*] You may need to manually run the SQL file"
    fi
else
    echo "[!] MySQL not found"
    echo "[*] Please install and start MySQL first"
    exit 1
fi

echo ""
echo "========================================"
echo "Setup Complete!"
echo "========================================"
echo ""
echo "[+] Application is ready to use!"
echo ""
echo "Access your application at:"
echo "    Home Page: http://localhost/mini_crm/"
echo "    Admin Login: http://localhost/mini_crm/admin/login.php"
echo ""
echo "Admin Credentials:"
echo "    Username: admin"
echo "    Password: password"
echo ""
