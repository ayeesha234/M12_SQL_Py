-- =========================
-- Create CUSTOMER table
-- =========================
CREATE TABLE IF NOT EXISTS Customer (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    country TEXT
);

-- =========================
-- Create PRODUCT table
-- =========================
CREATE TABLE IF NOT EXISTS Product (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    customer_id INTEGER,
    export_country TEXT
);

-- =========================
-- Insert sample data into Customer
-- =========================
INSERT INTO Customer (customer_id, customer_name, country) VALUES
(1, 'Arun Kumar', 'India'),
(2, 'Aarav Sharma', 'India'),
(3, 'George Martin', 'USA'),
(4, 'Rohit Verma', 'Canada'),
(5, 'Aaron Ford', 'UK'),
(6, 'Sonia Brown', 'Australia');

-- =========================
-- Insert sample data into Product
-- =========================
INSERT INTO Product (product_id, product_name, customer_id, export_country) VALUES
(101, 'Laptop', 1, 'USA'),
(102, 'Mobile', 2, 'UK'),
(103, 'Tablet', 3, 'Germany'),
(104, 'Printer', 5, 'France'),
(105, 'Monitor', 1, '
