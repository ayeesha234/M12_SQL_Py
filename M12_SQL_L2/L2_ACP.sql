-- Drop the table if it already exists
DROP TABLE IF EXISTS CUSTOMER;

-- Create CUSTOMER table
CREATE TABLE CUSTOMER (
    CUSTOMER_ID INTEGER PRIMARY KEY,
    NAME TEXT,
    CITY TEXT,
    GRADE INTEGER
);

-- Insert sample customer records
INSERT INTO CUSTOMER (CUSTOMER_ID, NAME, CITY, GRADE) VALUES
(1, 'Amit', 'NEW YORK', 120),
(2, 'Rahul', 'DELHI', 90),
(3, 'Sneha', 'NEW YORK', 80),
(4, 'John', 'LONDON', 110),
(5, 'Priya', 'NEW YORK', 150);

-- Customers who belong to New York OR have grade above 100
SELECT * FROM CUSTOMER
WHERE CITY = 'NEW YORK' OR GRADE > 100;

-- Customers who belong to New York AND have grade more than 100
SELECT * FROM CUSTOMER
WHERE CITY = 'NEW YORK' AND GRADE > 100;
