<?php
// Admin dashboard
session_start();
require_once '../config/db.php';

if (!isset($_SESSION['loggedin']) || $_SESSION['loggedin'] !== true) {
    header('Location: login.php');
    exit;
}

// Get counts
$total_leads = $pdo->query("SELECT COUNT(*) FROM leads")->fetchColumn();
$total_clients = $pdo->query("SELECT COUNT(*) FROM clients")->fetchColumn();

// Get recent 5 enquiries
$recent_leads = $pdo->query("SELECT l.*, p.name as product_name FROM leads l LEFT JOIN products p ON l.product_id = p.id ORDER BY l.created_at DESC LIMIT 5")->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini CRM - Admin Dashboard</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Admin Dashboard</h1>
        <nav>
            <a href="dashboard.php">Dashboard</a>
            <a href="leads.php">Leads</a>
            <a href="clients.php">Clients</a>
            <a href="logout.php">Logout</a>
        </nav>
    </header>
    <main>
        <h1>Admin Dashboard</h1>
        <div class="stats-container">
            <div class="stat-card">
                <h3>Total Leads</h3>
                <p><?php echo $total_leads; ?></p>
            </div>
            <div class="stat-card">
                <h3>Total Clients</h3>
                <p><?php echo $total_clients; ?></p>
            </div>
        </div>
        
        <h2>Recent Enquiries</h2>
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Product</th>
                    <th>Status</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($recent_leads as $lead): ?>
                <tr>
                    <td><?php echo htmlspecialchars($lead['name']); ?></td>
                    <td><?php echo htmlspecialchars($lead['email']); ?></td>
                    <td><?php echo htmlspecialchars($lead['product_name'] ?? 'N/A'); ?></td>
                    <td><?php echo htmlspecialchars($lead['status']); ?></td>
                    <td><?php echo htmlspecialchars($lead['created_at']); ?></td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </main>
    <footer>
        <p>&copy; 2026 Mini CRM</p>
    </footer>
    <script src="../assets/js/script.js"></script>
</body>
</html>