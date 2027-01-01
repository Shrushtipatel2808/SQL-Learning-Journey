
-- =============================================
-- MODULE 04: SQL SUBQUERIES
-- Platform: Google BigQuery
-- Dataset: employees_practice
-- =============================================


-- Q1. Find employees earning more than the
-- average salary.
SELECT *
FROM `Db_1.employees_practice`
WHERE Salary > (
    SELECT AVG(Salary)
    FROM `Db_1.employees_practice`
);


-- Q2. Find the employee with the highest salary.
SELECT *
FROM `Db_1.employees_practice`
WHERE Salary = (
    SELECT MAX(Salary)
    FROM `Db_1.employees_practice`
);


-- Q3. Find the employee with the lowest salary.
SELECT *
FROM `Db_1.employees_practice`
WHERE Salary = (
    SELECT MIN(Salary)
    FROM `Db_1.employees_practice`
);


-- Q4. Find employees older than the average age
-- of all employees.
SELECT *
FROM `Db_1.employees_practice`
WHERE Age > (
    SELECT AVG(Age)
    FROM `Db_1.employees_practice`
);


-- Q5. Find employees earning more than Aarav.
SELECT *
FROM `Db_1.employees_practice`
WHERE Salary > (
    SELECT Salary
    FROM `Db_1.employees_practice`
    WHERE Name = 'Aarav'
);


-- Q6. Find the second-highest distinct salary.
SELECT MAX(Salary) AS Second_Highest_Salary
FROM `Db_1.employees_practice`
WHERE Salary < (
    SELECT MAX(Salary)
    FROM `Db_1.employees_practice`
);


-- Q7. Find the third-highest distinct salary.
SELECT MAX(Salary) AS Third_Highest_Salary
FROM `Db_1.employees_practice`
WHERE Salary < (
    SELECT MAX(Salary) AS Second_Highest_Salary
    FROM `Db_1.employees_practice`
    WHERE Salary < (
        SELECT MAX(Salary) AS Highest_Salary
        FROM `Db_1.employees_practice`
    )
);


-- Q8. Find employees earning more than the
-- average salary of the IT department.
SELECT *
FROM `Db_1.employees_practice`
WHERE Salary > (
    SELECT AVG(Salary)
    FROM `Db_1.employees_practice`
    WHERE Department = 'IT'
);



-- Q9. Find employees working in the same
-- department as Riya, excluding Riya.
SELECT *
FROM `Db_1.employees_practice`
WHERE Department = (
    SELECT Department
    FROM `Db_1.employees_practice`
    WHERE Name = 'Riya'
)
AND Name != 'Riya';


-- Q10. Find employees living in the same city
-- as Kabir, excluding Kabir.
SELECT *
FROM `Db_1.employees_practice`
WHERE City = (
    SELECT City
    FROM `Db_1.employees_practice`
    WHERE Name = 'Kabir'
)
AND Name != 'Kabir';


-- Q11. Find employees working in departments
-- having more than 4 employees.
SELECT *
FROM `Db_1.employees_practice`
WHERE Department IN (
    SELECT Department
    FROM `Db_1.employees_practice`
    GROUP BY Department
    HAVING COUNT(*) > 4
);


-- Q12. Find employees living in cities having
-- more than 5 employees.
SELECT *
FROM `Db_1.employees_practice`
WHERE City IN (
    SELECT City
    FROM `Db_1.employees_practice`
    GROUP BY City
    HAVING COUNT(*) > 5
);



-- Q13. Find employees earning less than the
-- average salary of the Finance department.
SELECT *
FROM `Db_1.employees_practice`
WHERE Salary < (
    SELECT AVG(Salary)
    FROM `Db_1.employees_practice`
    WHERE Department = 'Finance'
);


-- Q14. Find departments whose average salary
-- is greater than the overall average salary
SELECT Department
FROM `Db_1.employees_practice`
GROUP BY Department
HAVING AVG(Salary) > (
    SELECT AVG(Salary)
    FROM `Db_1.employees_practice`
);


-- Q15. Find employees working in departments
-- that have no employees in Pune.
SELECT *
FROM `Db_1.employees_practice`
WHERE Department NOT IN (
    SELECT Department
    FROM `Db_1.employees_practice`
    WHERE City = 'Pune'
);



-- Q16. Find employees earning more than the
-- average salary of their own department.
SELECT *
FROM `Db_1.employees_practice` AS e1
WHERE e1.Salary > (
    SELECT AVG(e2.Salary)
    FROM `Db_1.employees_practice` AS e2
    WHERE e2.Department = e1.Department
);

-- Q17. Find the highest-paid employee
-- in each department.
SELECT *
FROM `Db_1.employees_practice` AS e1
WHERE e1.Salary = (
    SELECT MAX(e2.Salary)
    FROM `Db_1.employees_practice` AS e2
    WHERE e2.Department = e1.Department
);


-- Q18. Find the youngest employee in each city.
SELECT *
FROM `Db_1.employees_practice` AS e1
WHERE e1.Age = (
    SELECT MIN(e2.Age)
    FROM `Db_1.employees_practice` AS e2
    WHERE e2.City = e1.City
);


-- Q19. Display each employee's name, salary,
-- company average salary and salary difference
-- from the company average.
SELECT Name,
       Salary,
       (
           SELECT AVG(Salary)
           FROM `Db_1.employees_practice`
       ) AS Company_Avg,
       Salary - (
           SELECT AVG(Salary)
           FROM `Db_1.employees_practice`
       ) AS Salary_Difference
FROM `Db_1.employees_practice`;


-- Q20. Find the department with the highest
-- average salary.


-- =====

========================================
-- END OF SQL SUBQUERY PRACTICE QUESTIONS
-- =============================================
