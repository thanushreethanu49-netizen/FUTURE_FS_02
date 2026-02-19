<?php
// Admin clients management
session_start();
require_once '../config/db.php';

if (!isset($_SESSION['loggedin']) || $_SESSION['loggedin'] !== true) {
    header('Location: login.php');
    exit;
}

// Handle payment status update
if (isset($_GET['update_payment']) && isset($_GET['id'])) {
    $id = $_GET['id'];
    $status = $_GET['status'];
    $stmt = $pdo->prepare("UPDATE clients SET payment_status = ? WHERE id = ?");
    $stmt->execute([$status, $id]);
    header('Location: clients.php');
    exit;
}

// Fetch clients
$stmt = $pdo->query("SELECT c.*, l.name as lead_name, p.name as product_name FROM clients c LEFT JOIN leads l ON c.lead_id = l.id LEFT JOIN products p ON c.product_id = p.id ORDER BY c.confirmation_date DESC");
$clients = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini CRM - Clients</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <header>
        <h1>Manage Clients</h1>
        <nav>
            <a href="dashboard.php">Dashboard</a>
            <a href="leads.php">Leads</a>
            <a href="clients.php">Clients</a>
            <a href="logout.php">Logout</a>
        </nav>
    </header>
    <main>
        <p>Here you can view and manage clients.</p>
        <table>
            <thead>
                <tr>
                    <th>Lead Name</th>
                    <th>Product</th>
                    <th>Payment Status</th>
                    <th>Confirmation Date</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($clients as $client): ?>
                <tr>
                    <td><?php echo htmlspecialchars($client['lead_name'] ?? 'N/A'); ?></td>
                    <td><?php echo htmlspecialchars($client['product_name'] ?? 'N/A'); ?></td>
                    <td>
                        <select onchange="updatePayment(<?php echo $client['id']; ?>, this.value)">
                            <option value="pending" <?php echo $client['payment_status'] == 'pending' ? 'selected' : ''; ?>>Pending</option>
                            <option value="paid" <?php echo $client['payment_status'] == 'paid' ? 'selected' : ''; ?>>Paid</option>
                            <option value="failed" <?php echo $client['payment_status'] == 'failed' ? 'selected' : ''; ?>>Failed</option>
                        </select>
                    </td>
                    <td><?php echo htmlspecialchars($client['confirmation_date'] ?? 'N/A'); ?></td>
                    <td><a href="#">View Details</a></td>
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
        function updatePayment(id, status) {
            window.location.href = '?update_payment=1&id=' + id + '&status=' + status;
        }
    </script>
</body>
</html>