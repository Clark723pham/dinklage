<?php
include 'db.php';

if (isset($_SESSION['email'])) {
    saveAuditLog($conn, $_SESSION['email'], "Logged out", "Login", "SUCCESS");
}

session_destroy();
header("Location: login.php");
exit();
?>