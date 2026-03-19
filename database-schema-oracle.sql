-- Medical Insurance Management System - Oracle Database Schema
-- Compatible with Oracle 12c, 18c, 19c, 21c
-- Last Updated: March 12, 2026

-- ============================================================================
-- USERS TABLE
-- ============================================================================
CREATE TABLE users (
    id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1),
    name VARCHAR2(255) NOT NULL,
    email VARCHAR2(255) UNIQUE NOT NULL,
    password VARCHAR2(255) NOT NULL,
    contact VARCHAR2(20) NOT NULL,
    address VARCHAR2(500) NOT NULL,
    role VARCHAR2(50) DEFAULT 'USER',
    active NUMBER(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT ck_user_active CHECK (active IN (0, 1)),
    CONSTRAINT ck_user_role CHECK (role IN ('USER', 'ADMIN'))
);

-- Create indexes for users table
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_active ON users(active);

-- ============================================================================
-- POLICIES TABLE
-- ============================================================================
CREATE TABLE policies (
    policy_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1),
    policy_name VARCHAR2(255) NOT NULL,
    policy_type VARCHAR2(50) NOT NULL,
    coverage_amount NUMBER(12, 2) NOT NULL,
    premium_amount NUMBER(12, 2) NOT NULL,
    duration NUMBER(5) NOT NULL,
    description CLOB,
    active NUMBER(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (policy_id),
    CONSTRAINT ck_policy_active CHECK (active IN (0, 1)),
    CONSTRAINT ck_policy_type CHECK (policy_type IN ('Health', 'Life', 'Dental', 'Accident', 'Critical Illness')),
    CONSTRAINT ck_policy_coverage CHECK (coverage_amount > 0),
    CONSTRAINT ck_policy_premium CHECK (premium_amount > 0)
);

-- Create indexes for policies table
CREATE INDEX idx_policies_type ON policies(policy_type);
CREATE INDEX idx_policies_active ON policies(active);
CREATE INDEX idx_policies_created ON policies(created_at);

-- Create full-text search index (using context for search)
CREATE INDEX idx_policies_search ON policies(policy_name) 
    INDEXTYPE IS CTXSYS.CONTEXT;

-- ============================================================================
-- CLAIMS TABLE
-- ============================================================================
CREATE TABLE claims (
    claim_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1),
    user_id NUMBER NOT NULL,
    policy_id NUMBER NOT NULL,
    claim_amount NUMBER(12, 2) NOT NULL,
    description CLOB,
    status VARCHAR2(50) DEFAULT 'PENDING',
    rejection_reason CLOB,
    document_data BLOB,
    document_name VARCHAR2(255),
    claim_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approval_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (claim_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id) ON DELETE RESTRICT,
    CONSTRAINT ck_claim_status CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    CONSTRAINT ck_claim_amount CHECK (claim_amount > 0)
);

-- Create indexes for claims table
CREATE INDEX idx_claims_user_id ON claims(user_id);
CREATE INDEX idx_claims_policy_id ON claims(policy_id);
CREATE INDEX idx_claims_status ON claims(status);
CREATE INDEX idx_claims_date ON claims(claim_date);
CREATE INDEX idx_claims_user_status ON claims(user_id, status);

-- ============================================================================
-- PAYMENTS TABLE
-- ============================================================================
CREATE TABLE payments (
    payment_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1),
    user_id NUMBER NOT NULL,
    policy_id NUMBER NOT NULL,
    amount NUMBER(12, 2) NOT NULL,
    payment_method VARCHAR2(50) NOT NULL,
    status VARCHAR2(50) DEFAULT 'PENDING',
    transaction_id VARCHAR2(255) UNIQUE,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (payment_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id) ON DELETE RESTRICT,
    CONSTRAINT ck_payment_status CHECK (status IN ('PENDING', 'COMPLETED', 'FAILED')),
    CONSTRAINT ck_payment_method CHECK (payment_method IN ('CREDIT_CARD', 'DEBIT_CARD', 'NET_BANKING', 'WALLET')),
    CONSTRAINT ck_payment_amount CHECK (amount > 0)
);

-- Create indexes for payments table
CREATE INDEX idx_payments_user_id ON payments(user_id);
CREATE INDEX idx_payments_policy_id ON payments(policy_id);
CREATE INDEX idx_payments_status ON payments(status);
CREATE INDEX idx_payments_txn_id ON payments(transaction_id);
CREATE INDEX idx_payments_date ON payments(payment_date);
CREATE INDEX idx_payments_user_status ON payments(user_id, status);

-- ============================================================================
-- AUDIT LOG TABLE (Optional - for tracking changes)
-- ============================================================================
CREATE TABLE audit_log (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY(START WITH 1 INCREMENT BY 1),
    entity_type VARCHAR2(50) NOT NULL,
    entity_id NUMBER NOT NULL,
    action VARCHAR2(50) NOT NULL,
    old_values CLOB,
    new_values CLOB,
    changed_by NUMBER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (audit_id),
    FOREIGN KEY (changed_by) REFERENCES users(id) ON DELETE SET NULL
);

CREATE INDEX idx_audit_entity ON audit_log(entity_type, entity_id);
CREATE INDEX idx_audit_action ON audit_log(action);
CREATE INDEX idx_audit_date ON audit_log(changed_at);

-- ============================================================================
-- VIEWS FOR REPORTING
-- ============================================================================

-- View: Monthly Claim Statistics
CREATE OR REPLACE VIEW v_claim_statistics AS
SELECT 
    TO_CHAR(claim_date, 'YYYY-MM') AS month,
    COUNT(*) AS total_claims,
    SUM(CASE WHEN status = 'APPROVED' THEN 1 ELSE 0 END) AS approved_claims,
    SUM(CASE WHEN status = 'REJECTED' THEN 1 ELSE 0 END) AS rejected_claims,
    SUM(CASE WHEN status = 'PENDING' THEN 1 ELSE 0 END) AS pending_claims,
    SUM(claim_amount) AS total_claim_amount
FROM claims
GROUP BY TO_CHAR(claim_date, 'YYYY-MM')
ORDER BY month DESC;

-- View: Monthly Payment Statistics
CREATE OR REPLACE VIEW v_payment_statistics AS
SELECT 
    TO_CHAR(payment_date, 'YYYY-MM') AS month,
    COUNT(*) AS total_payments,
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) AS completed_payments,
    SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS failed_payments,
    SUM(CASE WHEN status = 'PENDING' THEN 1 ELSE 0 END) AS pending_payments,
    SUM(amount) AS total_payment_amount
FROM payments
GROUP BY TO_CHAR(payment_date, 'YYYY-MM')
ORDER BY month DESC;

-- View: User Policy Summary
CREATE OR REPLACE VIEW v_user_policy_summary AS
SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email,
    p.policy_id,
    p.policy_name,
    p.policy_type,
    p.premium_amount,
    (SELECT COUNT(*) FROM claims c WHERE c.user_id = u.id AND c.policy_id = p.policy_id) AS total_claims,
    (SELECT COUNT(*) FROM claims c WHERE c.user_id = u.id AND c.policy_id = p.policy_id AND c.status = 'APPROVED') AS approved_claims,
    (SELECT COUNT(*) FROM payments py WHERE py.user_id = u.id AND py.policy_id = p.policy_id AND py.status = 'COMPLETED') AS completed_payments
FROM users u
CROSS JOIN policies p
WHERE u.active = 1 AND p.active = 1;

-- View: Dashboard Summary
CREATE OR REPLACE VIEW v_dashboard_summary AS
SELECT 
    (SELECT COUNT(*) FROM users WHERE active = 1) AS total_active_users,
    (SELECT COUNT(*) FROM users WHERE role = 'ADMIN') AS total_admins,
    (SELECT COUNT(*) FROM policies WHERE active = 1) AS total_active_policies,
    (SELECT COUNT(*) FROM claims WHERE status = 'PENDING') AS pending_claims,
    (SELECT COUNT(*) FROM claims WHERE status = 'APPROVED') AS approved_claims,
    (SELECT COUNT(*) FROM claims WHERE status = 'REJECTED') AS rejected_claims,
    (SELECT SUM(amount) FROM payments WHERE status = 'COMPLETED') AS total_payments_completed,
    (SELECT COUNT(*) FROM payments WHERE status = 'PENDING') AS pending_payments,
    CURRENT_TIMESTAMP AS last_updated
FROM DUAL;

-- ============================================================================
-- STORED PROCEDURES
-- ============================================================================

-- Procedure: Generate Monthly Report
CREATE OR REPLACE PROCEDURE sp_generate_monthly_report(
    p_report_month IN VARCHAR2,
    p_report_type IN VARCHAR2 DEFAULT 'CLAIMS'
)
IS
    v_total_records NUMBER;
    v_total_amount NUMBER;
    v_unique_users NUMBER;
BEGIN
    IF p_report_type = 'CLAIMS' THEN
        SELECT 
            COUNT(*),
            SUM(claim_amount),
            COUNT(DISTINCT user_id)
        INTO v_total_records, v_total_amount, v_unique_users
        FROM claims
        WHERE TO_CHAR(claim_date, 'YYYY-MM') = p_report_month;
        
        DBMS_OUTPUT.PUT_LINE('Claims Report for ' || p_report_month);
        DBMS_OUTPUT.PUT_LINE('Total Claims: ' || v_total_records);
        DBMS_OUTPUT.PUT_LINE('Total Amount: ' || v_total_amount);
        DBMS_OUTPUT.PUT_LINE('Unique Users: ' || v_unique_users);
        
    ELSIF p_report_type = 'PAYMENTS' THEN
        SELECT 
            COUNT(*),
            SUM(amount),
            COUNT(DISTINCT user_id)
        INTO v_total_records, v_total_amount, v_unique_users
        FROM payments
        WHERE TO_CHAR(payment_date, 'YYYY-MM') = p_report_month
        AND status = 'COMPLETED';
        
        DBMS_OUTPUT.PUT_LINE('Payments Report for ' || p_report_month);
        DBMS_OUTPUT.PUT_LINE('Total Payments: ' || v_total_records);
        DBMS_OUTPUT.PUT_LINE('Total Amount: ' || v_total_amount);
        DBMS_OUTPUT.PUT_LINE('Unique Users: ' || v_unique_users);
    END IF;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END sp_generate_monthly_report;
/

-- Procedure: Approve Claim
CREATE OR REPLACE PROCEDURE sp_approve_claim(
    p_claim_id IN NUMBER,
    p_approval_notes IN VARCHAR2 DEFAULT NULL
)
IS
BEGIN
    UPDATE claims
    SET 
        status = 'APPROVED',
        approval_date = CURRENT_TIMESTAMP,
        updated_at = CURRENT_TIMESTAMP
    WHERE claim_id = p_claim_id;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END sp_approve_claim;
/

-- Procedure: Reject Claim
CREATE OR REPLACE PROCEDURE sp_reject_claim(
    p_claim_id IN NUMBER,
    p_rejection_reason IN VARCHAR2
)
IS
BEGIN
    UPDATE claims
    SET 
        status = 'REJECTED',
        rejection_reason = p_rejection_reason,
        approval_date = CURRENT_TIMESTAMP,
        updated_at = CURRENT_TIMESTAMP
    WHERE claim_id = p_claim_id;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END sp_reject_claim;
/

-- Procedure: Complete Payment
CREATE OR REPLACE PROCEDURE sp_complete_payment(
    p_payment_id IN NUMBER
)
IS
BEGIN
    UPDATE payments
    SET 
        status = 'COMPLETED',
        completion_date = CURRENT_TIMESTAMP,
        updated_at = CURRENT_TIMESTAMP
    WHERE payment_id = p_payment_id;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END sp_complete_payment;
/

-- ============================================================================
-- SEQUENCES (Alternative to IDENTITY - for older Oracle versions)
-- ============================================================================
-- Uncomment if using Oracle 11g or earlier (without IDENTITY support)
/*
CREATE SEQUENCE seq_users_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_policies_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_claims_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_payments_id START WITH 1 INCREMENT BY 1;
*/

-- ============================================================================
-- SAMPLE DATA
-- ============================================================================

-- Insert default admin user
INSERT INTO users (name, email, password, contact, address, role, active) 
VALUES (
    'System Administrator',
    'admin@medical.com',
    '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy73B0e',
    '9999999999',
    'System Admin',
    'ADMIN',
    1
);

-- Insert sample test user
INSERT INTO users (name, email, password, contact, address, role, active) 
VALUES (
    'Test User',
    'test@medical.com',
    '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy73B0e',
    '8888888888',
    'Test Address, Test City',
    'USER',
    1
);

-- Insert sample policies
INSERT INTO policies (policy_name, policy_type, coverage_amount, premium_amount, duration, description, active) 
VALUES (
    'Comprehensive Health Coverage',
    'Health',
    500000,
    5000,
    12,
    'Comprehensive health insurance covering hospitalization, surgeries, and outpatient care',
    1
);

INSERT INTO policies (policy_name, policy_type, coverage_amount, premium_amount, duration, description, active) 
VALUES (
    'Life Insurance Plus',
    'Life',
    1000000,
    3000,
    12,
    'Life insurance policy providing financial security for your family',
    1
);

INSERT INTO policies (policy_name, policy_type, coverage_amount, premium_amount, duration, description, active) 
VALUES (
    'Dental Care Protection',
    'Dental',
    100000,
    1500,
    12,
    'Dental insurance covering regular checkups, cleanings, and procedures',
    1
);

INSERT INTO policies (policy_name, policy_type, coverage_amount, premium_amount, duration, description, active) 
VALUES (
    'Accidental Coverage',
    'Accident',
    300000,
    2000,
    12,
    'Insurance coverage for accidental injuries and emergency medical care',
    1
);

INSERT INTO policies (policy_name, policy_type, coverage_amount, premium_amount, duration, description, active) 
VALUES (
    'Critical Illness Protection',
    'Critical Illness',
    750000,
    4500,
    12,
    'Protection against critical illnesses with lump-sum coverage',
    1
);

-- Commit all inserts
COMMIT;

-- ============================================================================
-- GRANT PERMISSIONS (Adjust user names as needed)
-- ============================================================================
/*
-- Uncomment and modify these commands if you have a specific application user
CREATE USER medical_user IDENTIFIED BY "medical_password_123";
GRANT CREATE SESSION TO medical_user;
GRANT CREATE TABLE TO medical_user;
GRANT UNLIMITED TABLESPACE TO medical_user;

-- Grant privileges on tables
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO medical_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON policies TO medical_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON claims TO medical_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO medical_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO medical_user;

-- Grant execute on procedures
GRANT EXECUTE ON sp_generate_monthly_report TO medical_user;
GRANT EXECUTE ON sp_approve_claim TO medical_user;
GRANT EXECUTE ON sp_reject_claim TO medical_user;
GRANT EXECUTE ON sp_complete_payment TO medical_user;
*/

-- ============================================================================
-- VERIFICATION QUERIES
-- ============================================================================

-- Verify tables creation
SELECT table_name FROM user_tables WHERE table_name IN ('USERS', 'POLICIES', 'CLAIMS', 'PAYMENTS', 'AUDIT_LOG') ORDER BY table_name;

-- Verify indexes creation
SELECT index_name FROM user_indexes WHERE table_name IN ('USERS', 'POLICIES', 'CLAIMS', 'PAYMENTS') ORDER BY index_name;

-- Verify data insertion
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_policies FROM policies;

-- ============================================================================
-- END OF ORACLE DATABASE SCHEMA
-- ============================================================================
-- 
-- Notes:
-- 1. This script is compatible with Oracle 12c, 18c, 19c, and 21c
-- 2. Uses IDENTITY columns for auto-increment (Oracle 12c+)
-- 3. All constraints are enforced at database level
-- 4. Indexes are created for optimal query performance
-- 5. Views provide pre-built reporting queries
-- 6. Stored procedures automate common operations
-- 7. Default admin user: admin@medical.com / admin123 (BCrypt hashed)
-- 8. All timestamps are set to CURRENT_TIMESTAMP automatically
--
-- To run this script:
-- sqlplus system/password@database_name < database-schema-oracle.sql
--
-- Or in SQL*Plus:
-- SQL> @database-schema-oracle.sql
--
-- Version: 1.0.0
-- Last Updated: March 12, 2026
-- ============================================================================
