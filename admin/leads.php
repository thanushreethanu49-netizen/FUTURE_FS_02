<?php
// Admin leads management
session_start();
require_once '../config/db.php';

if (!isset($_SESSION['loggedin']) || $_SESSION['loggedin'] !== true) {
    header('Location: login.php');
    exit;
}

// Handle status update
if (isset($_GET['update_status']) && isset($_GET['id'])) {
    $id = $_GET['id'];
    $status = $_GET['status'];
    $stmt = $pdo->prepare("UPDATE leads SET status = ? WHERE id = ?");
    $stmt->execute([$status, $id]);
    header('Location: leads.php');
    exit;
}

// Handle convert to client
if (isset($_GET['convert']) && isset($_GET['id'])) {
    $lead_id = $_GET['id'];
    
    // Get lead details
    $stmt = $pdo->prepare("SELECT * FROM leads WHERE id = ?");
    $stmt->execute([$lead_id]);
    $lead = $stmt->fetch();
    
    if ($lead) {
        // Insert into clients
        $stmt = $pdo->prepare("INSERT INTO clients (lead_id, product_id, payment_status, confirmation_date) VALUES (?, ?, 'pending', CURDATE())");
        $stmt->execute([$lead_id, $lead['product_id']]);
        
        // Update lead status
        $stmt = $pdo->prepare("UPDATE leads SET status = 'converted' WHERE id = ?");
        $stmt->execute([$lead_id]);
        
        header('Location: leads.php');
        exit;
    }
}

// Fetch leads
$stmt = $pdo->query("SELECT l.*, p.name as product_name FROM leads l LEFT JOIN products p ON l.product_id = p.id ORDER BY l.created_at DESC");
$leads = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini CRM - Leads</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Manage Leads</h1>
        <nav>
            <a href="dashboard.php">Dashboard</a>
            <a href="leads.php">Leads</a>
            <a href="clients.php">Clients</a>
            <a href="logout.php">Logout</a>
        </nav>
    </header>
    <main>
        <p>Here you can view and manage leads.</p>
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Product</th>
                    <th>Message</th>
                    <th>Status</th>
                    <th>Created At</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($leads as $lead): ?>
                <tr>
                    <td><?php echo htmlspecialchars($lead['name']); ?></td>
                    <td><?php echo htmlspecialchars($lead['phone']); ?></td>
                    <td><?php echo htmlspecialchars($lead['product_name'] ?? 'N/A'); ?></td>
                    <td>
                        <select onchange="updateStatus(<?php echo $lead['id']; ?>, this.value)">
                            <option value="new" <?php echo $lead['status'] == 'new' ? 'selected' : ''; ?>>New</option>
                            <option value="contacted" <?php echo $lead['status'] == 'contacted' ? 'selected' : ''; ?>>Contacted</option>
                            <option value="interested" <?php echo $lead['status'] == 'interested' ? 'selected' : ''; ?>>Interested</option>
                            <option value="not_interested" <?php echo $lead['status'] == 'not_interested' ? 'selected' : ''; ?>>Not Interested</option>
                            <option value="converted" <?php echo $lead['status'] == 'converted' ? 'selected' : ''; ?>>Converted</option>
                        </select>
                    </td>
                    <td><?php echo htmlspecialchars($lead['created_at']); ?></td>
                    <td>
                        <?php if ($lead['status'] != 'converted'): ?>
                        <a href="?convert=1&id=<?php echo $lead['id']; ?>" onclick="return confirm('Convert this lead to client?')">Convert to Client</a>
                        <?php else: ?>
                        Converted
                        <?php endif; ?>
                    </td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </main>
    <footer>
        <p>&copy; 2026 Mini CRM</p>
    </footer>
    <script src="../assets/js/script.js"></script>
    <script>
        function updateStatus(id, status) {
            window.location.href = '?update_status=1&id=' + id + '&status=' + status;
        }
    </script>
</body>
</html>