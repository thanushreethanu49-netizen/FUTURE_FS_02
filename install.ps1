# Mini CRM - Automated PowerShell Installer
# Run as Administrator

Write-Host "`n╔════════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                                        ║" -ForegroundColor Cyan
Write-Host "║           MINI CRM - AUTOMATED INSTALLATION & SETUP                  ║" -ForegroundColor Cyan
Write-Host "║                                                                        ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

# Check if running as admin
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")

if (-not $isAdmin) {
    Write-Host "[!] This script requires Administrator privileges!" -ForegroundColor Red
    Write-Host "`nPlease run PowerShell as Administrator and execute:`n" -ForegroundColor Yellow
    Write-Host "    Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process" -ForegroundColor Green
    Write-Host '    & ''c:\Users\ashue\OneDrive\Desktop\FUTURE_INTERN_TASK02\mini_crm\install.ps1''' -ForegroundColor Green
    Read-Host "`nPress Enter to exit"
    exit 1
}

Write-Host "[+] Running as Administrator`n" -ForegroundColor Green

# Define paths
$xamppPath = "C:\xampp"
$projectPath = "c:\Users\ashue\OneDrive\Desktop\FUTURE_INTERN_TASK02\mini_crm"
$htdocsPath = "$xamppPath\htdocs\mini_crm"

Write-Host "════════════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "STEP 1: Checking XAMPP Installation" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

if (Test-Path $xamppPath) {
    Write-Host "[+] XAMPP found at $xamppPath" -ForegroundColor Green
} else {
    Write-Host "[!] XAMPP not found - attempting download and installation..." -ForegroundColor Yellow
    Write-Host "[*] This may take several minutes..." -ForegroundColor Yellow
    
    # Create temp directory
    $tempDir = "$env:TEMP\xampp_setup"
    if (-not (Test-Path $tempDir)) {
        New-Item -ItemType Directory -Path $tempDir | Out-Null
    }
    
    $xamppInstaller = "$tempDir\xampp-installer.exe"
    
    Write-Host "[*] Downloading XAMPP 8.2..." -ForegroundColor Cyan
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri "https://sourceforge.net/projects/xampp/files/XAMPP%20Windows/8.2.12/xampp-windows-x64-8.2.12-0-VS16-installer.exe/download" `
            -OutFile $xamppInstaller -UseBasicParsing -TimeoutSec 600
        Write-Host "[+] Download completed" -ForegroundColor Green
    } catch {
        Write-Host "[!] Download failed: $_" -ForegroundColor Red
        Write-Host "`n[*] Please download XAMPP manually:" -ForegroundColor Yellow
        Write-Host "    https://www.apachefriends.org/download.html" -ForegroundColor Cyan
        Write-Host "`nAfter installation, run this script again." -ForegroundColor Yellow
        Read-Host "`nPress Enter to exit"
        exit 1
    }
    
    if (Test-Path $xamppInstaller) {
        Write-Host "[*] Starting XAMPP installer..." -ForegroundColor Cyan
        & $xamppInstaller
        
        Write-Host "`n[*] Waiting for XAMPP installation to complete..." -ForegroundColor Cyan
        Start-Sleep -Seconds 30
        
        if (-not (Test-Path $xamppPath)) {
            Write-Host "[!] XAMPP installation may have failed" -ForegroundColor Red
            Write-Host "[*] Please complete the installation manually" -ForegroundColor Yellow
            Read-Host "`nPress Enter to exit"
            exit 1
        }
    }
}

Write-Host "`n════════════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "STEP 2: Copying Project Files" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

if (-not (Test-Path $htdocsPath)) {
    Write-Host "[*] Creating mini_crm in htdocs..." -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $htdocsPath | Out-Null
}

Write-Host "[*] Copying files..." -ForegroundColor Cyan
Copy-Item -Path "$projectPath\*" -Destination $htdocsPath -Recurse -Force | Out-Null
Write-Host "[+] Files copied successfully" -ForegroundColor Green

Write-Host "`n════════════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "STEP 3: Starting Services" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "[*] Starting Apache..." -ForegroundColor Cyan
$apacheStart = "$xamppPath\apache_start.bat"
if (Test-Path $apacheStart) {
    & cmd /c $apacheStart 2>$null
    Start-Sleep -Seconds 2
    Write-Host "[+] Apache started" -ForegroundColor Green
} else {
    Write-Host "[!] Apache batch file not found" -ForegroundColor Yellow
}

Write-Host "[*] Starting MySQL..." -ForegroundColor Cyan
$mysqlStart = "$xamppPath\mysql_start.bat"
if (Test-Path $mysqlStart) {
    & cmd /c $mysqlStart 2>$null
    Start-Sleep -Seconds 3
    Write-Host "[+] MySQL started" -ForegroundColor Green
} else {
    Write-Host "[!] MySQL batch file not found" -ForegroundColor Yellow
}

Write-Host "`n════════════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "STEP 4: Setting Up Database" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "[*] Creating mini_crm database..." -ForegroundColor Cyan
$schemaFile = "$projectPath\config\schema.sql"

if (Test-Path $schemaFile) {
    try {
        # Use mysql directly with PowerShell piping
        Get-Content $schemaFile | & "$xamppPath\mysql\bin\mysql.exe" -u root
        Write-Host "[+] Database created successfully" -ForegroundColor Green
    } catch {
        Write-Host "[!] Database creation encountered an error" -ForegroundColor Yellow
        Write-Host "[*] This may be normal - MySQL might still be initializing" -ForegroundColor Yellow
    }
} else {
    Write-Host "[!] Schema file not found: $schemaFile" -ForegroundColor Red
}

Write-Host "`n════════════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "✨ SETUP COMPLETE - LAUNCHING APPLICATION ✨" -ForegroundColor Green
Write-Host "════════════════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "[+] Your Mini CRM is ready!" -ForegroundColor Green
Write-Host "`n🌐 Application URL:" -ForegroundColor Cyan
Write-Host "    http://localhost/mini_crm/" -ForegroundColor Yellow
Write-Host "`n👤 Admin Login:" -ForegroundColor Cyan
Write-Host "    Username: admin" -ForegroundColor Yellow
Write-Host "    Password: password" -ForegroundColor Yellow

Write-Host "`n[*] Opening browser in 3 seconds..." -ForegroundColor Cyan
Start-Sleep -Seconds 3

# Open browser
Start-Process "http://localhost/mini_crm/admin/login.php"

Write-Host "`n[+] Browser opened!" -ForegroundColor Green
Write-Host "`n💡 Tips:" -ForegroundColor Cyan
Write-Host "   • Home page shows all products" -ForegroundColor White
Write-Host "   • Click 'Enquire Now' to submit a lead" -ForegroundColor White
Write-Host "   • Go to /admin/login.php to access admin panel" -ForegroundColor White
Write-Host "   • Use admin/password to login" -ForegroundColor White

Write-Host "`n[!] Important: Keep XAMPP running while using the application" -ForegroundColor Yellow
Write-Host "`n════════════════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Read-Host "Press Enter to exit"

<?php
// Enquiry form
require_once 'config/db.php';

// Fetch products for dropdown
$products = $pdo->query("SELECT id, name FROM products")->fetchAll();

$success = '';
$error = '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process the form data
    $name = trim($_POST['name']);
    $phone = trim($_POST['phone']);
    $email = trim($_POST['email']);
    $product_id = $_POST['product_id'];
    $message = trim($_POST['message']);
    
    // Validation
    if (empty($name) || empty($phone) || empty($email) || empty($product_id) || empty($message)) {
        $error = "Please fill in all required fields.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = "Please enter a valid email address.";
    } elseif (!preg_match('/^[0-9+\-\s()]+$/', $phone)) {
        $error = "Please enter a valid phone number (numbers only).";
    } else {
        // Insert into leads table
        try {
            $stmt = $pdo->prepare("INSERT INTO leads (name, phone, email, product_id, message, status) VALUES (?, ?, ?, ?, ?, 'new')");
            $stmt->execute([$name, $phone, $email, $product_id, $message]);
            $success = "Thank you for your inquiry, $name! We will contact you soon.";
        } catch (PDOException $e) {
            $error = "Error submitting inquiry: " . $e->getMessage();
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini CRM - Contact</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <header>
        <nav>
            <a href="index.php">Home</a>
            <a href="contact.php">Contact</a>
            <a href="admin/login.php">Admin</a>
        </nav>
    </header>
    <main>
        <div class="contact-container">
            <h2>Contact Us</h2>
            <p>We'd love to hear from you. Send us a message and we'll respond as soon as possible.</p>
            
            <?php if (!empty($success)): ?>
                <div class="success-message">
                    <?php echo htmlspecialchars($success); ?>
                </div>
            <?php endif; ?>
            
            <?php if (!empty($error)): ?>
                <div class="error-message">
                    <?php echo htmlspecialchars($error); ?>
                </div>
            <?php endif; ?>
            
            <form method="post" action="" class="contact-form">
                <div class="form-group">
                    <label for="name">Name: <span class="required">*</span></label>
                    <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone: <span class="required">*</span></label>
                    <input type="tel" id="phone" name="phone" pattern="[0-9+\-\s()]+" title="Please enter a valid phone number" value="<?php echo isset($_POST['phone']) ? htmlspecialchars($_POST['phone']) : ''; ?>" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email: <span class="required">*</span></label>
                    <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
                </div>
                
                <div class="form-group">
                    <label for="product_id">Product/Service: <span class="required">*</span></label>
                    <select id="product_id" name="product_id" required>
                        <option value="">Select a product</option>
                        <?php foreach ($products as $product): ?>
                        <option value="<?php echo $product['id']; ?>" <?php echo (isset($_POST['product_id']) && $_POST['product_id'] == $product['id']) ? 'selected' : ''; ?>><?php echo htmlspecialchars($product['name']); ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="message">Message: <span class="required">*</span></label>
                    <textarea id="message" name="message" rows="5" required><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
                </div>
                
                <div class="form-group">
                    <input type="submit" value="Submit Inquiry" class="submit-btn">
                </div>
            </form>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Mini CRM</p>
    </footer>
    <script src="assets/js/script.js"></script>
</body>
</html>
