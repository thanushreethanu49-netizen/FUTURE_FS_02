<?php
// Home page
require_once 'config/db.php';

// Fetch products
$stmt = $pdo->query("SELECT * FROM products ORDER BY id");
$products = $stmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mini CRM - Home</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <header>
        <h1>Welcome to Mini CRM</h1>
        <nav>
            <a href="index.php">Home</a>
            <a href="contact.php">Contact</a>
            <a href="admin/login.php">Admin</a>
        </nav>
    </header>
    <main>
        <h2>Our Services</h2>
        <div class="products-container">
            <?php foreach ($products as $product): ?>
            <div class="product-card">
                <img src="assets/images/<?php echo htmlspecialchars($product['image'] ?: 'placeholder.jpg'); ?>" alt="<?php echo htmlspecialchars($product['name']); ?>">
                <h3><?php echo htmlspecialchars($product['name']); ?></h3>
                <p><?php echo htmlspecialchars($product['description']); ?></p>
                <p class="price">$<?php echo number_format($product['price'], 2); ?></p>
                <a href="contact.php" class="enquire-btn">Enquire Now</a>
            </div>
            <?php endforeach; ?>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Mini CRM</p>
    </footer>
    <script src="assets/js/script.js"></script>
</body>
</html>