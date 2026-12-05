<?php
session_start();

$host = "localhost";
$user = "root";
$pass = "1234";
$db   = "dinklage_db";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Function to record every login, add, edit, or delete in audit_logs
function saveAuditLog($conn, $email, $action, $category, $result) {
    $stmt = $conn->prepare("INSERT INTO audit_logs (user_email, action, category, result) VALUES (?, ?, ?, ?)");
    $stmt->bind_param("ssss", $email, $action, $category, $result);
    $stmt->execute();
}
?>