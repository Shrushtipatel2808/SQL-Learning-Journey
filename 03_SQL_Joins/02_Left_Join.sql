-- SQL Learning Journey
-- Topic 02: LEFT JOIN

-- Topics Covered:
-- 1. Basic LEFT JOIN
-- 2. Matching and non-matching records
-- 3. NULL handling
-- 4. LEFT JOIN with WHERE
-- 5. Aggregate functions
-- 6. GROUP BY and HAVING
-- 7. COALESCE
-- 8. Multiple LEFT JOIN
-- 9. LEFT JOIN with subquery
-- 10. ON vs WHERE

-- LEFT JOIN returns all records from the left table
-- and matching records from the right table.
-- If there is no match, right table values will be NULL.


-- Q1. Display all employees with their managers.
-- Include employees without matching departments.

SELECT a.EmpID, a.Name, a.Department, b.Manager
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.departments` AS b
ON a.Department = b.Department;


-- Q2. Display all employees with their attendance details.
-- Include employees without attendance records.

SELECT a.EmpID, a.Name, b.HoursWorked
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID;


-- Q3. Display all departments with their employees.
-- Include departments without employees.

SELECT a.Department, a.Manager, b.EmpID, b.Name
FROM `Db_1.departments` AS a
LEFT JOIN `Db_1.employees_practice` AS b
ON a.Department = b.Department;


-- Q4. Find employees who do not have a matching department.

SELECT a.EmpID, a.Name, a.Department
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
WHERE b.Department IS NULL;


-- Q5. Find employees who do not have any attendance records.

SELECT a.EmpID, a.Name
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
WHERE b.EmpID IS NULL;


-- Q6. Find departments that do not have any employees.

SELECT a.Department, a.Manager
FROM `Db_1.departments` AS a
LEFT JOIN `Db_1.employees_practice` AS b
ON a.Department = b.Department
WHERE b.EmpID IS NULL;


-- Q7. Display employees earning more than 50000
-- along with their managers.
-- Include employees without matching departments.

SELECT a.EmpID, a.Name, a.Salary, b.Manager
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
WHERE a.Salary > 50000;


-- Q8. Count the number of employees in each department.
-- Include departments having zero employees.

SELECT a.Department, COUNT(b.EmpID) AS Total_Employees
FROM `Db_1.departments` AS a
LEFT JOIN `Db_1.employees_practice` AS b
ON a.Department = b.Department
GROUP BY a.Department;

-- COUNT(column) ignores NULL values.
-- COUNT(*) counts all rows, including unmatched rows.


-- Q9. Count attendance records for each employee.
-- Include employees with zero attendance records.

SELECT a.EmpID, a.Name,
       COUNT(b.EmpID) AS Total_Attendance
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
GROUP BY a.EmpID, a.Name;


-- Q10. Calculate total working hours for each employee.
-- Include employees without attendance records.

SELECT a.EmpID, a.Name,
       SUM(b.HoursWorked) AS Total_Hours
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
GROUP BY a.EmpID, a.Name;


-- Q11. Calculate total working hours for each employee.
-- Display 0 instead of NULL for missing attendance.

SELECT a.EmpID, a.Name,
       COALESCE(SUM(b.HoursWorked), 0) AS Total_Hours
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
GROUP BY a.EmpID, a.Name;

-- COALESCE returns the first non-NULL value.


-- Q12. Calculate average working hours for each employee.
-- Include employees without attendance records.

SELECT a.EmpID, a.Name,
       AVG(b.HoursWorked) AS Avg_Hours
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
GROUP BY a.EmpID, a.Name;


-- Q13. Calculate total salary for each department.
-- Include departments without employees.

SELECT a.Department,
       SUM(b.Salary) AS Total_Salary
FROM `Db_1.departments` AS a
LEFT JOIN `Db_1.employees_practice` AS b
ON a.Department = b.Department
GROUP BY a.Department;


-- Q14. Find departments having zero employees using HAVING.

SELECT a.Department,
       COUNT(b.EmpID) AS Total_Employees
FROM `Db_1.departments` AS a
LEFT JOIN `Db_1.employees_practice` AS b
ON a.Department = b.Department
GROUP BY a.Department
HAVING COUNT(b.EmpID) = 0;


-- Q15. Find employees having fewer than 3 attendance records.
-- Include employees with zero attendance records.

SELECT a.EmpID, a.Name,
       COUNT(b.EmpID) AS Total_Attendance
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
GROUP BY a.EmpID, a.Name
HAVING COUNT(b.EmpID) < 3;


-- Q16. Display all employees with their manager
-- and attendance details using multiple LEFT JOINs.

SELECT a.EmpID, a.Name, b.Manager, c.HoursWorked
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
LEFT JOIN `Db_1.attendance` AS c
ON a.EmpID = c.EmpID;


-- Q17. Display all employees with their manager
-- and total working hours.

SELECT a.EmpID, a.Name, b.Manager,
       SUM(c.HoursWorked) AS Total_Hours
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
LEFT JOIN `Db_1.attendance` AS c
ON a.EmpID = c.EmpID
GROUP BY a.EmpID, a.Name, b.Manager;


-- Q18. Display employees earning above the company
-- average salary along with their managers.

SELECT a.EmpID, a.Name, a.Salary, b.Manager
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.departments` AS b
ON a.Department = b.Department
WHERE a.Salary > (
    SELECT AVG(Salary)
    FROM `Db_1.employees_practice`
);


-- Q19. Display all employees with attendance records
-- having working hours greater than 8.
-- Include employees without matching attendance records.

SELECT a.EmpID, a.Name, b.HoursWorked
FROM `Db_1.employees_practice` AS a
LEFT JOIN `Db_1.attendance` AS b
ON a.EmpID = b.EmpID
AND b.HoursWorked > 8;

-- ON filters matching records during the join.
-- WHERE filters rows after the join.
-- Using AND inside ON keeps all left table records.


-- Q20. Generate a department-wise report containing
-- employee count, average salary and total salary.
-- Include departments without employees.

SELECT a.Department,
       COUNT(b.EmpID) AS Total_Employees,
       AVG(b.Salary) AS Avg_Salary,
       SUM(b.Salary) AS Total_Salary
FROM `Db_1.departments` AS a
LEFT JOIN `Db_1.employees_practice` AS b
ON a.Department = b.Department
GROUP BY a.Department;


-- Key Learnings:
-- LEFT JOIN keeps all records from the left table.
-- Unmatched right table values are NULL.
-- Multiple matches can increase the number of rows.
-- COUNT(column) ignores NULL values.
-- SUM and AVG return NULL when all values are NULL.
-- COALESCE is useful for handling missing values.
-- HAVING is used to filter grouped results.
-- Multiple tables can be joined in a single query.
-- ON and WHERE conditions can produce different results.
