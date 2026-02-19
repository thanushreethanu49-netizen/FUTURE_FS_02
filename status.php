<?php
// Quick Test Page - Shows if setup is working
echo "<!DOCTYPE html>";
echo "<html>";
echo "<head>";
echo "<title>Mini CRM - Status Check</title>";
echo "<style>";
echo "body { font-family: Arial; margin: 40px; }";
echo ".success { color: green; } .error { color: red; }";
echo "table { border-collapse: collapse; width: 100%; }";
echo "td { border: 1px solid #ddd; padding: 10px; }";
echo "</style>";
echo "</head>";
echo "<body>";
echo "<h1>Mini CRM - System Status Check</h1>";
echo "<table>";

// Check PHP Version
echo "<tr>";
echo "<td><strong>PHP Version</strong></td>";
echo "<td class='success'>" . phpversion() . "</td>";
echo "</tr>";

// Check MySQL Extension
echo "<tr>";
echo "<td><strong>MySQL Extension</strong></td>";
if (extension_loaded('PDO') && extension_loaded('pdo_mysql')) {
    echo "<td class='success'>✓ PDO MySQL Installed</td>";
} else {
    echo "<td class='error'>✗ PDO MySQL Not Found</td>";
}
echo "</tr>";

// Check Database Connection
echo "<tr>";
echo "<td><strong>Database Connection</strong></td>";
try {
    $pdo = new PDO("mysql:host=localhost;dbname=mini_crm", "root", "");
    echo "<td class='success'>✓ Connected to mini_crm database</td>";
} catch (PDOException $e) {
    echo "<td class='error'>✗ Connection Failed: " . $e->getMessage() . "</td>";
}
echo "</tr>";

// Check Config File
echo "<tr>";
echo "<td><strong>Config File</strong></td>";
if (file_exists('config/db.php')) {
    echo "<td class='success'>✓ config/db.php exists</td>";
} else {
    echo "<td class='error'>✗ config/db.php not found</td>";
}
echo "</tr>";

echo "</table>";
echo "<br><hr>";
echo "<h2>Quick Navigation</h2>";
echo "<ul>";
echo "<li><a href='index.php'>🏠 Go to Home Page</a></li>";
echo "<li><a href='contact.php'>📧 Go to Contact Page</a></li>";
echo "<li><a href='admin/login.php'>🔐 Go to Admin Login</a></li>";
echo "</ul>";
echo "</body>";
echo "</html>";
?>
