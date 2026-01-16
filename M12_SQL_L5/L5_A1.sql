-- =========================
-- SALESMAN TABLE
-- =========================
CREATE TABLE IF NOT EXISTS Salesman (
    Salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    commission REAL
);

INSERT INTO Salesman (Salesman_id, name, city, commission) VALUES
('5001', 'James Hoog', 'New York', 0.15),
('5002', 'Nail Knite', 'Paris', 0.13),
('5003', 'Lauson Hen', 'San Jose', 0.12),
('5005', 'Pit Alex', 'London', 0.11),
('5006', 'Mc Lyon', 'Paris', 0.14),
('5007', 'Paul Adam', 'Rome', 0.13);

-- =========================
-- CUSTOMER TABLE
-- =========================
CREATE TABLE IF NOT EXISTS Customer (
    customer_id TEXT PRIMARY KEY,
    cust_name TEXT,
    city TEXT,
    grade INTEGER,
    Salesman_id TEXT
);

INSERT INTO Customer (customer_id, cust_name, city, grade, Salesman_id) VALUES
('3001', 'Brad Guzan', 'London', 200, '5005'),
('3002', 'Nick Rimando', 'New York', 100, '5001'),
('3005', 'Graham Zusi', 'California', 200, '5002'),
('3007', 'Brad Davis', 'New York', 200, '5001'),
('3009', 'Geoff Cameron', 'Berlin', 100, '5003');

-- =========================
-- ORDERS TABLE
-- =========================
CREATE TABLE IF NOT EXISTS Orders (
    ord_no TEXT PRIMARY KEY,
    purch_amt REAL,
    ord_date TEXT,
    customer_id TEXT,
    Salesman_id TEXT
);

INSERT INTO Orders (ord_no, purch_amt, ord_date, customer_id, Salesman_id) VALUES
('70001', 150.50, '2012-10-05', '3005', '5002'),
('70002', 65.26,  '2012-10-05', '3002', '5003'),
('70004', 110.50, '2012-08-17', '3009', '5007'),
('70005', 2400.60,'2012-07-27', '3007', '5006'),
('70007', 948.50, '2012-09-10', '3005', '5005'),
('70009', 270.65, '2012-09-10', '3001', '5001');

-- =========================
-- QUERIES
-- =========================

-- 1. Matching customers and salesmen by city
SELECT Customer.cust_name, Salesman.name, Salesman.city
FROM Customer
JOIN Salesman ON Customer.city = Salesman.city;

-- 2. Linking customers to their salesmen
SELECT Customer.cust_name, Salesman.name
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id;

-- 3. Orders where customer city is different from salesman city
SELECT Orders.ord_no, Customer.cust_name, Orders.customer_id
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
WHERE Customer.city <> Salesman.city;

-- 4. All orders with customer names
SELECT Orders.ord_no, Customer.cust_name
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;

-- 5. Customers with grades
SELECT Customer.cust_name AS "Customer", Customer.grade AS "Grade"
FROM Customer
WHERE Customer.grade IS NOT NULL;

-- 6. Customers with salesmen where commission is between 0.12 and 0.14
SELECT Customer.cust_name AS "Customer",
       Customer.city AS "City",
       Salesman.name AS "Salesman",
       Salesman.commission
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Salesman_id
WHERE Salesman.commission BETWEEN 0.12 AND 0.14;

-- 7. Calculating commission for orders where customer grade >= 200
SELECT Orders.ord_no,
       Customer.cust_name,
       Salesman.commission AS "Commission %",
       Orders.purch_amt * Salesman.commission AS "Commission Amount"
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
WHERE Customer.grade >= 200;

-- 8. Orders on a specific date
SELECT *
FROM Customer
JOIN Orders ON Customer.customer_id = Orders.customer_id
WHERE Orders.ord_date = '2012-10-05';
