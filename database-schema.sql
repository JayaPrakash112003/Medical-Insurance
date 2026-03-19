-- Medical Insurance Management System Database Schema

-- Create Database
CREATE DATABASE IF NOT EXISTS medical_insurance;
USE medical_insurance;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    contact VARCHAR(20) NOT NULL,
    address VARCHAR(500) NOT NULL,
    role VARCHAR(50) DEFAULT 'USER',
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_active (active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Policies Table
CREATE TABLE IF NOT EXISTS policies (
    policy_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    policy_name VARCHAR(255) NOT NULL,
    policy_type VARCHAR(50) NOT NULL,
    coverage_amount DECIMAL(12, 2) NOT NULL,
    premium_amount DECIMAL(12, 2) NOT NULL,
    duration INT NOT NULL,
    description LONGTEXT,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_policy_type (policy_type),
    INDEX idx_active (active),
    FULLTEXT INDEX idx_search (policy_name, description)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Claims Table
CREATE TABLE IF NOT EXISTS claims (
    claim_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    policy_id BIGINT NOT NULL,
    claim_amount DECIMAL(12, 2) NOT NULL,
    description LONGTEXT,
    status VARCHAR(50) DEFAULT 'PENDING',
    rejection_reason LONGTEXT,
    document_data LONGBLOB,
    document_name VARCHAR(255),
    claim_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approval_date TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id) ON DELETE RESTRICT,
    INDEX idx_user_id (user_id),
    INDEX idx_policy_id (policy_id),
    INDEX idx_status (status),
    INDEX idx_claim_date (claim_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Payments Table
CREATE TABLE IF NOT EXISTS payments (
    payment_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    policy_id BIGINT NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    transaction_id VARCHAR(255) UNIQUE,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_date TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id) ON DELETE RESTRICT,
    INDEX idx_user_id (user_id),
    INDEX idx_policy_id (policy_id),
    INDEX idx_status (status),
    INDEX idx_transaction_id (transaction_id),
    INDEX idx_payment_date (payment_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert default admin user (password: admin123 - BCrypt hashed)
INSERT INTO users (name, email, password, contact, address, role, active) VALUES
('System Administrator', 'admin@medical.com', '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy73B0e', '9999999999', 'System Admin', 'ADMIN', TRUE);

-- Insert sample policies
INSERT INTO policies (policy_name, policy_type, coverage_amount, premium_amount, duration, description, active) VALUES
('Comprehensive Health Coverage', 'Health', 500000.00, 5000.00, 12, 'Comprehensive health insurance covering hospitalization, surgeries, and outpatient care', TRUE),
('Life Insurance Plus', 'Life', 1000000.00, 3000.00, 12, 'Life insurance policy providing financial security for your family', TRUE),
('Dental Care Protection', 'Dental', 100000.00, 1500.00, 12, 'Dental insurance covering regular checkups, cleanings, and procedures', TRUE),
('Accidental Coverage', 'Accident', 300000.00, 2000.00, 12, 'Insurance coverage for accidental injuries and emergency medical care', TRUE);

-- Create view for monthly claim statistics
CREATE OR REPLACE VIEW v_claim_statistics AS
SELECT 
    DATE_FORMAT(claim_date, '%Y-%m') as month,
    COUNT(*) as total_claims,
    SUM(CASE WHEN status = 'APPROVED' THEN 1 ELSE 0 END) as approved_claims,
    SUM(CASE WHEN status = 'REJECTED' THEN 1 ELSE 0 END) as rejected_claims,
    SUM(CASE WHEN status = 'PENDING' THEN 1 ELSE 0 END) as pending_claims,
    SUM(claim_amount) as total_claim_amount
FROM claims
GROUP BY DATE_FORMAT(claim_date, '%Y-%m')
ORDER BY month DESC;

-- Create view for monthly payment statistics
CREATE OR REPLACE VIEW v_payment_statistics AS
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') as month,
    COUNT(*) as total_payments,
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) as completed_payments,
    SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END) as failed_payments,
    SUM(CASE WHEN status = 'PENDING' THEN 1 ELSE 0 END) as pending_payments,
    SUM(amount) as total_payment_amount
FROM payments
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY month DESC;

-- Create stored procedure for generating monthly report
DELIMITER $$

CREATE PROCEDURE sp_generate_monthly_report(IN report_month VARCHAR(7))
BEGIN
    SELECT 
        'Claims Report' as report_type,
        report_month as period,
        (SELECT COUNT(*) FROM claims WHERE DATE_FORMAT(claim_date, '%Y-%m') = report_month) as total_records,
        (SELECT SUM(claim_amount) FROM claims WHERE DATE_FORMAT(claim_date, '%Y-%m') = report_month) as total_amount,
        (SELECT COUNT(DISTINCT user_id) FROM claims WHERE DATE_FORMAT(claim_date, '%Y-%m') = report_month) as unique_users;
END$$

DELIMITER ;

-- Commit changes
COMMIT;
