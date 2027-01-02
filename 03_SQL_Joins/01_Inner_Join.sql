
-- ==================================================
-- CHAPTER 03: SQL JOINS
-- TOPIC 01: INNER JOIN
-- ==================================================
-- Platform : Google BigQuery
-- Dataset  : Db_1
-- Level    : Beginner to Intermediate
-- Goal     : SQL for Data Science and AI/ML
-- ==================================================


-- ==================================================
-- TOPICS COVERED
-- ==================================================

-- 01. INNER JOIN
-- 02. Table Aliases
-- 03. Joining Two Tables
-- 04. INNER JOIN with WHERE
-- 05. Filtering Joined Records


-- ==================================================
-- DATASETS USED
-- ==================================================

-- Table 1: employees_practice
-- Columns: EmpID, Name, Department, City, Salary, Age

-- Table 2: departments
-- Columns: DeptID, Department, Manager, Budget

-- Table 3: projects

-- Table 4: attendance


-- ==================================================
-- TABLE RELATIONSHIPS
-- ==================================================

-- employees_practice.Department = departments.Department

-- departments.DeptID = projects.DeptID

-- employees_practice.EmpID = attendance.EmpID


-- ==================================================
-- CONCEPT: INNER JOIN
-- ==================================================

-- Definition:
-- INNER JOIN returns only matching records
-- from two or more tables.

-- Syntax:
-- SELECT columns
-- FROM table1
-- INNER JOIN table2
-- ON table1.column = table2.column;

-- Key Points:
-- 1. Returns matching records only.
-- 2. Unmatched records are excluded.
-- 3. ON specifies the joining condition.
-- 4. Aliases make queries shorter and readable.
-- 5. WHERE filters the joined records.


-- ==================================================
-- LEVEL 1: BEGINNER
-- ==================================================

-- Q1. Display employee name, department
-- and department manager.

SELECT e.Name, e.Department, d.Manager
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department;


-- Q2. Display employee name, salary
-- and department budget.

SELECT e.Name, e.Salary, d.Budget
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department;


-- Q3. Display employee ID, name, department
-- and department ID.

SELECT e.EmpID, e.Name, e.Department, d.DeptID
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department;


-- Q4. Display employee name, attendance date
-- and attendance status.

SELECT e.Name, a.Date, a.Status
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID;


-- Q5. Display project name and its
-- department name.

SELECT p.ProjectName, d.Department
FROM `Db_1.projects` AS p
INNER JOIN `Db_1.departments` AS d
ON p.DeptID = d.DeptID;


-- ==================================================
-- LEVEL 2: INNER JOIN WITH WHERE
-- ==================================================

-- Q6. Display IT employees along with
-- their department manager.

SELECT e.Name, e.Department, d.Manager
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
WHERE e.Department = 'IT';


-- Q7. Display employees earning more than
-- 50000 along with their manager name.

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


-- Q9. Display employee name and attendance
-- date for employees marked Present.

SELECT e.Name, a.Date
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
WHERE a.Status = 'Present';


-- Q10. Display project names belonging
-- to the Finance department.

SELECT p.ProjectName, d.Department
FROM `Db_1.projects` AS p
INNER JOIN `Db_1.departments` AS d
ON p.DeptID = d.DeptID
WHERE d.Department = 'Finance';


-- ==================================================
-- LEVEL 3: INNER JOIN WITH AGGREGATE FUNCTIONS
-- ==================================================


-- Q11. Display department name, manager
-- and total number of employees.

SELECT e.Department, d.Manager,
       COUNT(e.EmpID) AS TotalEmployees
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager;


-- Q12. Display department name, manager
-- and average employee salary.

SELECT e.Department, d.Manager,
       AVG(e.Salary) AS AvgSalary
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager;


-- Q13. Display employee name and total
-- attendance records for each employee.

SELECT e.Name,
       COUNT(*) AS TotalAttendance
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
GROUP BY e.EmpID, e.Name;


-- Q14. Display employee name and total
-- attendance hours worked.

SELECT e.Name,
       SUM(a.HoursWorked) AS TotalHours
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.attendance` AS a
ON e.EmpID = a.EmpID
GROUP BY e.EmpID, e.Name;


-- Q15. Display departments having more
-- than 4 employees along with manager name.

SELECT e.Department, d.Manager,
       COUNT(e.EmpID) AS TotalEmployees
FROM `Db_1.employees_practice` AS e
INNER JOIN `Db_1.departments` AS d
ON e.Department = d.Department
GROUP BY e.Department, d.Manager
HAVING COUNT(e.EmpID) > 4;


-- ==================================================
-- END OF LEVEL 3
-- ==================================================



-- ==================================================
-- LEARNING OUTCOMES
-- ==================================================

-- 1. Understood INNER JOIN fundamentals.
-- 2. Identified common columns between tables.
-- 3. Used table aliases.
-- 4. Combined data from relational tables.
-- 5. Applied WHERE conditions with INNER JOIN.
-- 6. Practiced employee and department analysis.


-- ==================================================
-- PRACTICE SUMMARY
-- ==================================================

-- Total Questions     : 10
-- Completed Questions : 10
-- Beginner Questions  : 5
-- Intermediate        : 5
-- Status              : COMPLETED

-- ==================================================
-- END OF TOPIC 01: INNER JOIN
-- ==================================================
