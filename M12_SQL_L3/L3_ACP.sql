-- Create EMPLOYEE table
CREATE TABLE IF NOT EXISTS EMPLOYEE (
    EMP_ID INTEGER,
    EMP_NAME TEXT,
    DEPARTMENT TEXT,
    SALARY REAL
);

-- Insert sample employee data
INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, DEPARTMENT, SALARY) VALUES
(1, 'Ramesh', 'HR', 35000),
(2, 'Suresh', 'IT', 50000),
(3, 'Priya', 'Finance', 45000),
(4, 'Anita', 'IT', 60000),
(5, 'Karthik', 'HR', 30000);

-- Find total salary of all employees
SELECT SUM(SALARY) AS Total_Salary
FROM EMPLOYEE;

-- Find average salary of employees
SELECT AVG(SALARY) AS Average_Salary
FROM EMPLOYEE;

-- Count total number of departments
SELECT COUNT(DISTINCT DEPARTMENT) AS Department_Count
FROM EMPLOYEE;

-- Find minimum salary
SELECT MIN(SALARY) AS Minimum_Salary
FROM EMPLOYEE;

-- Find maximum salary
SELECT MAX(SALARY) AS Maximum_Salary
FROM EMPLOYEE;
