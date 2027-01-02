-- SQL Learning Journey
-- Topic 03: RIGHT JOIN

-- Topics Covered:
-- 1. Basic RIGHT JOIN
-- 2. Matching and non-matching records
-- 3. NULL handling
-- 4. RIGHT JOIN with IS NULL
-- 5. Aggregate functions
-- 6. GROUP BY and HAVING
-- 7. COALESCE
-- 8. ON vs WHERE

-- RIGHT JOIN returns all records from the right table
-- and matching records from the left table.
-- If there is no match, left table values will be NULL.


-- Q1. Display all departments with their employees,
-- including departments without employees.

SELECT a.EmpID, a.Name, b.Department
FROM `Db_1.employees_practice` AS a
RIGHT JOIN `Db_1.departments` AS b
ON a.Department = b.Department;


-- Q2. Display all employees with their attendance details,
-- including employees without attendance.

SELECT b.EmpID, b.Name, a.HoursWorked
FROM `Db_1.attendance` AS a
RIGHT JOIN `Db_1.employees_practice` AS b
ON a.EmpID = b.EmpID;


-- Q3. Display all departments with their managers
-- and employee salaries.

SELECT b.Department, b.Manager, a.Name, a.Salary
FROM `Db_1.employees_practice` AS a
RIGHT JOIN `Db_1.departments` AS b
ON a.Department = b.Department;


-- Q4. Find departments that do not have any employees.

SELECT b.Department, b.Manager
FROM `Db_1.employees_practice` AS a
RIGHT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
WHERE a.EmpID IS NULL;


-- Q5. Find employees who do not have any attendance records.

SELECT b.EmpID, b.Name
FROM `Db_1.attendance` AS a
RIGHT JOIN `Db_1.employees_practice` AS b
ON a.EmpID = b.EmpID
WHERE a.EmpID IS NULL;


-- Q6. Count employees in each department,
-- including departments with zero employees.

SELECT b.Department,
       COUNT(a.EmpID) AS Total_Employees
FROM `Db_1.employees_practice` AS a
RIGHT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
GROUP BY b.Department;

-- COUNT(column) ignores NULL values.
-- COUNT(*) counts all rows.


-- Q7. Calculate total working hours for each employee.
-- Display 0 for employees without attendance.

SELECT b.EmpID, b.Name,
       COALESCE(SUM(a.HoursWorked), 0) AS Total_Hours
FROM `Db_1.attendance` AS a
RIGHT JOIN `Db_1.employees_practice` AS b
ON a.EmpID = b.EmpID
GROUP BY b.EmpID, b.Name;

-- COALESCE is used here to replace NULL with 0.


-- Q8. Calculate the average salary of each department,
-- including departments without employees.

SELECT b.Department,
       AVG(a.Salary) AS Avg_Salary
FROM `Db_1.employees_practice` AS a
RIGHT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
GROUP BY b.Department;


-- Q9. Find departments having fewer than 3 employees,
-- including departments with zero employees.

SELECT b.Department,
       COUNT(a.EmpID) AS Total_Employees
FROM `Db_1.employees_practice` AS a
RIGHT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
GROUP BY b.Department
HAVING COUNT(a.EmpID) < 3;


-- Q10. Display all employees with attendance records
-- having working hours greater than 8.
-- Include employees without matching attendance records.

SELECT b.EmpID, b.Name, a.HoursWorked
FROM `Db_1.attendance` AS a
RIGHT JOIN `Db_1.employees_practice` AS b
ON a.EmpID = b.EmpID
AND a.HoursWorked > 8;

-- AND inside ON checks both matching conditions.
-- RIGHT JOIN preserves all records from the right table.
-- WHERE may remove unmatched records.


-- Key Learnings:
-- RIGHT JOIN keeps all records from the right table.
-- Unmatched left table values are NULL.
-- IS NULL helps to find unmatched records.
-- COUNT(column) ignores NULL values.
-- COALESCE helps to handle missing values.
-- HAVING filters grouped results.
-- RIGHT JOIN can also be written as LEFT JOIN
-- by reversing the table positions.
