-- ═══════════════════════════════════════════════════════════════════════
--  real_estate_db.sql
--  Database schema for the Real Estate Property Listing Portal
--  Equivalent to the SQL_FILE/ folder in the original PHP project.
--
--  Usage:
--    mysql -u root -p < real_estate_db.sql
-- ═══════════════════════════════════════════════════════════════════════

CREATE DATABASE IF NOT EXISTS real_estate_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE real_estate_db;

-- ─────────────────────────────────────────────────────────────────────
-- 1. USERS  (auth/ tables)
-- ─────────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
    id          INT          NOT NULL AUTO_INCREMENT,
    full_name   VARCHAR(150) NOT NULL,
    email       VARCHAR(191) NOT NULL UNIQUE,
    password    VARCHAR(300) NOT NULL,          -- stored as "salt:hash"
    phone       VARCHAR(20)  DEFAULT '',
    role        ENUM('admin','agent','user') NOT NULL DEFAULT 'user',
    created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_users_email (email),
    INDEX idx_users_role  (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Seed: default admin account  (password = Admin@1234)
INSERT INTO users (full_name, email, password, phone, role) VALUES
('Admin User', 'admin@realestate.com',
 'dGVzdHNhbHQ=:samplehashedvalue_replace_with_real_hash', '0000000000', 'admin');
-- NOTE: Run PasswordUtil.hashPassword("Admin@1234") in Java to get the real hash,
--       then UPDATE users SET password='<hash>' WHERE email='admin@realestate.com';

-- ─────────────────────────────────────────────────────────────────────
-- 2. PROPERTIES  (service.php / index.php)
-- ─────────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS properties (
    id          INT             NOT NULL AUTO_INCREMENT,
    title       VARCHAR(255)    NOT NULL,
    description TEXT,
    type        ENUM('Sale','Rent') NOT NULL DEFAULT 'Sale',
    category    VARCHAR(100)    NOT NULL DEFAULT 'House',
                                          -- House, Apartment, Villa, Land, Commercial
    price       DECIMAL(15,2)   NOT NULL,
    location    VARCHAR(255)    NOT NULL,
    city        VARCHAR(100)    NOT NULL,
    bedrooms    TINYINT         NOT NULL DEFAULT 0,
    bathrooms   TINYINT         NOT NULL DEFAULT 0,
    area_sqft   DECIMAL(10,2)   DEFAULT 0,
    image_url   VARCHAR(500)    DEFAULT '',
    status      ENUM('Available','Sold','Rented') NOT NULL DEFAULT 'Available',
    agent_id    INT             NOT NULL,
    created_at  DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP
                                ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_prop_status   (status),
    INDEX idx_prop_type     (type),
    INDEX idx_prop_city     (city),
    INDEX idx_prop_agent    (agent_id),
    CONSTRAINT fk_prop_agent FOREIGN KEY (agent_id) REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample listings
INSERT INTO properties
    (title, description, type, category, price, location, city,
     bedrooms, bathrooms, area_sqft, image_url, status, agent_id)
VALUES
('Luxury 3BHK Apartment',
 'Spacious apartment with sea view, modern kitchen and gym access.',
 'Sale', 'Apartment', 12500000.00,
 '24 Marine Drive', 'Mumbai', 3, 2, 1450.00,
 'img/prop1.jpg', 'Available', 1),

('Cozy 2BHK House for Rent',
 'Well maintained house in a quiet neighbourhood with parking.',
 'Rent', 'House', 25000.00,
 '12 Rose Garden Lane', 'Pune', 2, 1, 950.00,
 'img/prop2.jpg', 'Available', 1),

('Commercial Office Space',
 'Prime location commercial space suitable for IT or retail.',
 'Sale', 'Commercial', 8000000.00,
 'Tech Park Road', 'Bangalore', 0, 2, 3200.00,
 'img/prop3.jpg', 'Available', 1),

('Villa with Private Pool',
 'Luxurious 4BHK villa with private pool and landscaped garden.',
 'Sale', 'Villa', 35000000.00,
 'Jubilee Hills', 'Hyderabad', 4, 4, 5500.00,
 'img/prop4.jpg', 'Available', 1),

('Studio Apartment for Rent',
 'Fully furnished studio near metro station.',
 'Rent', 'Apartment', 15000.00,
 'Sector 18', 'Noida', 1, 1, 450.00,
 'img/prop5.jpg', 'Available', 1);

-- ─────────────────────────────────────────────────────────────────────
-- 3. BOOKINGS  (booking.php / booking-table.php)
-- ─────────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS bookings (
    id           INT     NOT NULL AUTO_INCREMENT,
    property_id  INT     NOT NULL,
    user_id      INT     NOT NULL,
    booking_date DATE    NOT NULL,
    message      TEXT,
    status       ENUM('Pending','Confirmed','Cancelled') NOT NULL DEFAULT 'Pending',
    created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_book_property (property_id),
    INDEX idx_book_user     (user_id),
    INDEX idx_book_status   (status),
    CONSTRAINT fk_book_property FOREIGN KEY (property_id) REFERENCES properties(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_book_user FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ─────────────────────────────────────────────────────────────────────
-- 4. CONTACTS  (contact.php)
-- ─────────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS contacts (
    id         INT          NOT NULL AUTO_INCREMENT,
    name       VARCHAR(150) NOT NULL,
    email      VARCHAR(191) NOT NULL,
    phone      VARCHAR(20)  DEFAULT '',
    subject    VARCHAR(255) DEFAULT 'General Enquiry',
    message    TEXT         NOT NULL,
    created_at DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
