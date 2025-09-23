Create database B;
use B;
-- 1. Create Table
CREATE TABLE employees_1(
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2) DEFAULT 40000.00
);

-- 2. Insert Data
INSERT INTO employees_1 (id, name, department, salary)
VALUES (1, 'Alice Smith', 'HR', 50000.00);

INSERT INTO employees_1 (id, name, department, salary)
VALUES (2, 'Bob Johnson', NULL, 45000.00); -- Missing department handled with NULL

INSERT INTO employees_1 (id, name, department)
VALUES (3, 'Carol Lee', 'Finance'); -- Salary uses DEFAULT value

-- 3. Update Data
UPDATE employees_1
SET salary = 55000.00
WHERE id = 1; -- Updating Alice's salary

SET SQL_SAFE_UPDATES=0;
UPDATE employees_1
SET department = 'IT'
WHERE department IS NULL; -- Fixing missing department

-- 4. Delete Data
DELETE FROM employees_1
WHERE salary < 45000.00; -- Delete employees with salary below threshold

-- 5. Select to Check Current Data
SELECT * FROM employees_1;
