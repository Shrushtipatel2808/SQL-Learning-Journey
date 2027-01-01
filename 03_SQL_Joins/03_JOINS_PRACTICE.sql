-- ==================================================
-- CHAPTER 03: SQL JOINS
-- ==================================================
-- Platform : Google BigQuery
-- Dataset  : Db_1
-- Level    : Beginner to Advanced
-- Goal     : SQL for Data Science and AI/ML
-- ==================================================


-- ==================================================
-- TOPICS COVERED
-- ==================================================

-- 01. INNER JOIN
-- 02. LEFT JOIN
-- 03. RIGHT JOIN
-- 04. FULL OUTER JOIN
-- 05. CROSS JOIN
-- 06. SELF JOIN
-- 07. MULTIPLE TABLE JOINS
-- 08. JOIN WITH WHERE
-- 09. JOIN WITH GROUP BY AND HAVING
-- 10. JOIN WITH SUBQUERIES
-- 11. JOIN ON MULTIPLE COLUMNS
-- 12. JOIN WITH NULL VALUES
-- 13. ANTI JOIN
-- 14. ONE-TO-ONE RELATIONSHIPS
-- 15. ONE-TO-MANY RELATIONSHIPS
-- 16. MANY-TO-MANY RELATIONSHIPS
-- 17. DUPLICATE RECORDS HANDLING
-- 18. JOIN VS UNION
-- 19. JOIN VS SUBQUERY
-- 20. BASIC JOIN OPTIMIZATION


-- ==================================================
-- DATASETS USED
-- ==================================================

-- Table 1: employees_practice
-- Columns: EmpID, Name, Department, City, Salary, Age

-- Table 2: departments
-- Columns: DeptID, Department, Manager, Budget

-- Table 3: projects

-- Table 4: attendance

-- Optional Table 5: employee_projects
-- Used for advanced many-to-many relationships.


-- ==================================================
-- TABLE RELATIONSHIPS
-- ==================================================

-- employees_practice.Department = departments.Department

-- departments.DeptID = projects.DeptID

-- employees_practice.EmpID = attendance.EmpID

-- Optional advanced relationships:
-- employees_practice.EmpID = employee_projects.EmpID
-- employee_projects.ProjectID = projects.ProjectID


-- ==================================================
-- TOPIC 01: INNER JOIN
-- ==================================================

-- Definition:
-- INNER JOIN returns records that satisfy the
-- matching condition between two tables.

-- Syntax:
-- SELECT columns
-- FROM table1
-- INNER JOIN table2
-- ON table1.column = table2.column;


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
-- LEVEL 3: JOIN WITH AGGREGATE FUNCTIONS
-- ==================================================

-- Q11. Display department name, manager
-- and total number of employees.


-- Q12. Display department name, manager
-- and average employee salary.


-- Q13. Display employee name and total
-- attendance records for each employee.


-- Q14. Display employee name and total
-- attendance hours worked.


-- Q15. Display departments having more
-- than 4 employees along with manager name.


-- ==================================================
-- LEVEL 4: ADVANCED INNER JOIN
-- ==================================================

-- Q16. Display employee name, department,
-- manager and attendance status
-- using three tables.


-- Q17. Display employee name, department
-- and projects belonging to their department
-- using three tables.


-- Q18. Display department name, manager
-- and highest employee salary.


-- Q19. Display employees earning more than
-- the company average salary along with
-- their department manager.


-- Q20. Display employee ID, name, department,
-- salary, manager and total attendance hours
-- to prepare an employee analytics dataset.


-- ==================================================
-- END OF TOPIC 01: INNER JOIN
-- ==================================================


-- ==================================================
-- TOPIC 02: LEFT JOIN
-- ==================================================

-- Practice questions will be added after
-- completing INNER JOIN.


-- ==================================================
-- LEARNING STATUS: IN PROGRESS
-- ==================================================
