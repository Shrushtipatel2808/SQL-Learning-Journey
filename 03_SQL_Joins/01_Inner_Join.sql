-- ==========================================
-- CHAPTER 03: SQL JOINS
-- TOPIC 01: INNER JOIN
-- ==========================================

-- Platform: Google BigQuery
-- Dataset: Db_1
-- SQL Practice for Data Science and AI/ML


-- TOPICS COVERED

-- 1. INNER JOIN
-- 2. Table Aliases
-- 3. JOIN with WHERE
-- 4. JOIN with Aggregate Functions
-- 5. GROUP BY and HAVING
-- 6. Multiple Table JOIN
-- 7. JOIN with Subquery


-- TABLES USED

-- 1. employees_practice
-- 2. departments
-- 3. projects
-- 4. attendance


-- TABLE RELATIONSHIPS

-- employees_practice.Department = departments.Department
-- departments.DeptID = projects.DeptID
-- employees_practice.EmpID = attendance.EmpID


-- INNER JOIN

-- Returns only matching records from both tables.

-- Syntax:
-- SELECT columns
-- FROM table1
-- INNER JOIN table2
-- ON table1.column = table2.column;


-- ==========================================
-- LEVEL 1: BASIC INNER JOIN
-- ==========================================


-- Q1. Display employee name, department and manager.

SELECT e.Name, e.Department, d.Manager
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department;


-- Q2. Display employee name, salary and department budget.

SELECT e.Name, e.Salary, d.Budget
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department;


-- Q3. Display employee ID, name, department and department ID.

SELECT e.EmpID, e.Name, e.Department, d.DeptID
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department;


-- Q4. Display employee name, attendance date and status.

SELECT e.Name, a.Date, a.Status
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID;


-- Q5. Display project name and its department name.

SELECT p.ProjectName, d.Department
FROM `Db_1.projects` AS p
INNER JOIN `Db_1.departments` AS d
ON p.DeptID = d.DeptID;


-- ==========================================
-- LEVEL 2: INNER JOIN WITH WHERE
-- ==========================================


-- Q6. Display IT employees with their manager.

SELECT e.Name, e.Department, d.Manager
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
WHERE e.Department = 'IT';


-- Q7. Display employees earning more than 50000
-- along with their manager.

SELECT e.Name, e.Salary, d.Manager
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
WHERE e.Salary > 50000;


-- Q8. Display employees from Ahmedabad
-- along with their department budget.

SELECT e.Name, e.City, e.Department, d.Budget
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
WHERE e.City = 'Ahmedabad';


-- Q9. Display employee name and attendance date
-- for employees marked Present.

SELECT e.Name, a.Date
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
WHERE a.Status = 'Present';


-- Q10. Display projects belonging to Finance department.

SELECT p.ProjectName, d.Department
FROM `Db_1.projects` AS p
INNER JOIN `Db_1.departments` AS d
ON p.DeptID = d.DeptID
WHERE d.Department = 'Finance';


-- ==========================================
-- LEVEL 3: JOIN WITH AGGREGATE FUNCTIONS
-- ==========================================


-- Q11. Display department, manager and total employees.

SELECT e.Department, d.Manager,
       COUNT(e.EmpID) AS TotalEmployees
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager;


-- Q12. Display department, manager and average salary.

SELECT e.Department, d.Manager,
       AVG(e.Salary) AS AvgSalary
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager;


-- Q13. Find total attendance records for each employee.

SELECT e.Name,
       COUNT(*) AS TotalAttendance
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
GROUP BY e.EmpID, e.Name;


-- Q14. Find total working hours for each employee.

SELECT e.Name,
       SUM(a.HoursWorked) AS TotalHours
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
GROUP BY e.EmpID, e.Name;


-- Q15. Display departments having more than 4 employees
-- along with their manager.

SELECT e.Department, d.Manager,
       COUNT(*) AS TotalEmployees
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager
HAVING COUNT(*) > 4;


-- ==========================================
-- LEVEL 4: ADVANCED INNER JOIN
-- ==========================================


-- Q16. Display employee name, department,
-- manager and attendance status.

SELECT e.Name, e.Department, d.Manager, a.Status
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID;


-- Q17. Display employee name, department
-- and projects belonging to their department.

SELECT e.Name, e.Department, p.ProjectName
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
INNER JOIN `Db_1.projects` AS p
ON d.DeptID = p.DeptID;

-- Note: departments is used to connect employees and projects.
-- This gives department projects, not assigned employee projects.


-- Q18. Display department, manager and highest salary.

SELECT e.Department, d.Manager,
       MAX(e.Salary) AS HighestSalary
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager;


-- Q19. Display employees earning more than company
-- average salary along with their manager.

SELECT e.Name, e.Salary, d.Manager
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
WHERE e.Salary > (
    SELECT AVG(Salary)
    FROM `Db_1.employees_practice`
);


-- Q20. Display employee ID, name, department,
-- salary, manager and total working hours.

SELECT e.EmpID, e.Name, e.Department,
       e.Salary, d.Manager,
       SUM(a.HoursWorked) AS TotalHours
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
GROUP BY e.EmpID, e.Name, e.Department,
         e.Salary, d.Manager;


-- ==========================================
-- NOTES
-- ==========================================

-- INNER JOIN returns matching records only.

-- WHERE filters individual records.
-- HAVING filters groups.

-- GROUP BY is used for category-wise calculations.
-- Example: average salary of each department.

-- GROUP BY is not needed for overall calculations.
-- Example: average salary of the entire company.

-- A third table can be used when two tables
-- do not have a direct relationship.

-- COUNT(*) counts rows.
-- COUNT(column) counts non-NULL values.


-- ==========================================
-- PRACTICE SUMMARY
-- ==========================================

-- Total Questions: 20
-- Completed: 20
-- Topic: INNER JOIN
-- Next Topic: LEFT JOIN
