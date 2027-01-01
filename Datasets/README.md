# SQL Practice Datasets

This directory contains relational datasets used
throughout my SQL learning journey using Google BigQuery.

## Available Datasets

| Dataset | Description |
|---|---|
| employees_practice.csv | Employee information |
| departments.csv | Department, manager and budget details |
| projects.csv | Project information |
| employee_projects.csv | Employee-project assignments |
| attendance.csv | Employee attendance records |

## Table Relationships

| Table 1 | Table 2 | Common Column |
|---|---|---|
| Employees | Departments | Department |
| Employees | Attendance | EmpID |
| Employees | Employee Projects | EmpID |
| Employee Projects | Projects | ProjectID |
| Departments | Projects | DeptID |

## SQL Concepts Covered

- SQL Basics
- Aggregate Functions
- GROUP BY and HAVING
- SQL Joins
- Subqueries
- Multiple Table Joins
- Data Cleaning
- Feature Engineering
- Data Preparation for AI/ML

## Tools Used

- Google BigQuery
- SQL
- GitHub
- CSV Datasets

## Purpose

These datasets are designed for hands-on SQL practice,
data analysis, and machine learning data preparation.

All datasets contain sample data for educational purposes.
