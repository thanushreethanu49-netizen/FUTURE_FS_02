# Mini CRM - Setup Instructions

## ⚡ Quick Start (Windows with XAMPP)

### Option 1: Automatic Setup (Recommended)
1. **Download and install XAMPP** from https://www.apachefriends.org/
2. **Start XAMPP Control Panel**
3. Click **Start** on both Apache and MySQL
4. **Open PowerShell/Command Prompt** in the mini_crm folder
5. Run: `.\SETUP.bat`

The script will automatically:
- Copy all files to XAMPP
- Create the database
- Open your browser to http://localhost/mini_crm/

### Option 2: Manual Setup

1. **Install XAMPP**
   - Download from https://www.apachefriends.org/
   - Install to default location
   - Start Apache and MySQL

2. **Copy Project Files**
   - Copy the `mini_crm` folder to `C:\xampp\htdocs\`

3. **Setup Database**
   - Open XAMPP Shell
   - Run: `mysql -u root -p < C:\xampp\htdocs\mini_crm\config\schema.sql`
   - Press Enter when prompted for password (default: blank)

4. **Access Application**
   - Home: http://localhost/mini_crm/
   - Admin: http://localhost/mini_crm/admin/login.php

---

## 🐧 Linux/Mac Setup

1. **Install PHP, MySQL, Apache**
   ```bash
   # Ubuntu/Debian
   sudo apt-get install apache2 php mysql-server
   
   # macOS
   brew install php mysql apache2
   ```

2. **Make setup script executable**
   ```bash
   chmod +x setup.sh
   sudo ./setup.sh
   ```

3. **Access Application**
   - Home: http://localhost/mini_crm/
   - Admin: http://localhost/mini_crm/admin/login.php

---

## 📋 Admin Login Credentials

- **Username**: admin
- **Password**: password

---

## 🔍 Troubleshooting

### Issue: Port 80 already in use
**Solution**: Change XAMPP Apache port or stop other applications

### Issue: MySQL won't start
**Solution**: 
- Make sure no other MySQL instance is running
- Run XAMPP as Administrator

### Issue: Database error
**Solution**:
- Check that MySQL is started
- Verify database credentials in `config/db.php`

### Issue: PHP code is showing instead of executing
**Solution**:
- Make sure Apache is started
- Verify PHP is enabled in XAMPP

---

## 📁 Project Files

- `index.php` - Home page with products
- `contact.php` - Contact/Enquiry form
- `admin/login.php` - Admin authentication
- `admin/dashboard.php` - Admin overview
- `admin/leads.php` - Lead management
- `admin/clients.php` - Client management
- `config/db.php` - Database connection
- `config/schema.sql` - Database schema
- `assets/css/style.css` - Styling
- `assets/js/script.js` - JavaScript

---

## 🎯 Features

✅ Product showcase
✅ Lead enquiry form
✅ Admin authentication
✅ Lead management & status tracking
✅ Lead to client conversion
✅ Client management & payment tracking
✅ Responsive design
✅ Database integration

---

**Happy Learning! 🚀**
