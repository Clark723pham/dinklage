<?php
include 'db.php';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dinklage - PickleBall TBD</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<nav class="navbar">
    <a href="index.php" class="brand">Dinklage</a>
    <div class="nav-links">
        <a href="index.php" class="active">Courts</a>

        <!-- RBAC Check: Only Admin sees Audit Log -->
        <?php if (isset($_SESSION['role']) && $_SESSION['role'] == 'Admin'): ?>
            <a href="audit_log.php">Audit log</a>
        <?php endif; ?>

        <?php if (isset($_SESSION['full_name'])): ?>
            <a href="logout.php" class="btn-lime">
                <?= htmlspecialchars($_SESSION['role']) ?>: <?= htmlspecialchars($_SESSION['full_name']) ?> (Logout)
            </a>
        <?php else: ?>
            <a href="login.php" class="btn-lime">Sign In</a>
        <?php endif; ?>
    </div>
</nav>

<div class="container">
    <div class="card">
        <h2 style="margin-bottom: 10px;">PickleBall TBD - Designs and Functions, need further discussion</h2>
        <p style="color: #4b5563; margin-bottom: 20px;">
            Currently focused on the security features.
        </p>
    </div>

    <div style="margin-top: 24px;">
        <img src="images/amasing_placeholder.png" alt="AmaSing" style="width: 100%; max-width: 600px; display: block; margin: 0 auto;">
    </div>
</div>

</body>
</html>