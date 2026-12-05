CREATE DATABASE IF NOT EXISTS dinklage_db;
USE dinklage_db;

-- 1. ROLES TABLE
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role_type VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO roles (id, role_type) VALUES 
(1, 'Admin'),
(2, 'Staff'),
(3, 'Player');

-- 2. USERS TABLE (Features 1, 2, 3: Salted Hash, Lockout, RBAC)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role_id INT NOT NULL,
    failed_attempts INT DEFAULT 0,
    locked_until DATETIME NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

-- 3. AUDIT LOGS TABLE (Feature 4: Tracks Logins, Bookings, Edits, Deletes, & Security Events)
CREATE TABLE audit_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    user_email VARCHAR(100) NOT NULL,
    action VARCHAR(255) NOT NULL,
    category ENUM('Login', 'Booking', 'Edit', 'Delete', 'Security') NOT NULL,
    result ENUM('SUCCESS', 'FAILED') NOT NULL
);

-- 4. COURTS TABLE (Pickleball Court Monitoring & Management)
CREATE TABLE courts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    court_name VARCHAR(100) NOT NULL,
    hourly_rate DECIMAL(10, 2) NOT NULL DEFAULT 250.00,
    status ENUM('Available', 'Maintenance') NOT NULL DEFAULT 'Available'
);

INSERT INTO courts (court_name, hourly_rate, status) VALUES
('Court 1 - Indoor', 250.00, 'Available'),
('Court 2 - Indoor', 250.00, 'Available'),
('Court 3 - Indoor', 250.00, 'Available');

-- 5. RESERVATIONS TABLE (Includes Feature 6: AES-256 Encrypted Sensitive Fields)
CREATE TABLE reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    court_id INT NOT NULL,
    booking_date DATE NOT NULL,
    time_slot VARCHAR(50) NOT NULL,
    contact_encrypted TEXT NOT NULL,
    notes_encrypted TEXT NULL,
    status ENUM('Confirmed', 'Cancelled') NOT NULL DEFAULT 'Confirmed',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (court_id) REFERENCES courts(id)
);

-- 6. INTRUSION ALERTS TABLE (Feature 5: Flags Suspicious Login Attempts)
CREATE TABLE intrusion_alerts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    target_email VARCHAR(100) NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    attempt_count INT NOT NULL,
    description VARCHAR(255) NOT NULL,
    status ENUM('Active', 'Resolved') NOT NULL DEFAULT 'Active',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);