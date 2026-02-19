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