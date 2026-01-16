-- Create EMPLOYEE table
CREATE TABLE IF NOT EXISTS EMPLOYEE (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT,
    department TEXT,
    designation TEXT,
    salary REAL,
    city TEXT
);

-- Insert sample employee data
INSERT INTO EMPLOYEE (emp_id, emp_name, department, designation, salary, city) VALUES
(101, 'Amit Sharma', 'IT', 'Developer', 60000, 'Delhi'),
(102, 'Neha Verma', 'HR', 'Manager', 75000, 'Mumbai'),
(103, 'Rahul Mehta', 'Finance', 'Accountant', 50000, 'Pune'),
(104, 'Sneha Iyer', 'IT', 'Tester', 45000, 'Chennai'),
(105, 'Arjun Singh', 'Sales', 'Executive', 40000, 'Delhi'),
(106, 'Kavya Rao', 'IT', 'Developer', 65000, 'Bangalore');

-- Display all employee details
SELECT * FROM EMPLOYEE;

-- Filter employees with salary greater than 50000
SELECT emp_name, department, salary
FROM EMPLOYEE
WHERE salary > 50000;

-- Sort employees by salary in descending order
SELECT emp_name, department, salary
FROM EMPLOYEE
ORDER BY salary DESC;

-- Count number of employees in each department
SELECT department AS "Department",
       COUNT(*) AS "No of Employees"
FROM EMPLOYEE
GROUP BY department;

-- Find average salary in each department
SELECT department AS "Department",
       AVG(salary) AS "Average Salary"
FROM EMPLOYEE
GROUP BY department;

-- Employees from IT department with salary above 60000
SELECT emp_name, salary
FROM EMPLOYEE
WHERE department = 'IT' AND salary > 60000;
