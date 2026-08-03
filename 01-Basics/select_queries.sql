-- ==========================================================
-- File: select_queries.sql
-- Topic: SQL Basics - SELECT Statement
-- Database: company_db
-- ==========================================================

USE company_db;

-- ----------------------------------------------------------
-- 1. Display all records from employees
-- ----------------------------------------------------------

SELECT *
FROM employees;

-- ----------------------------------------------------------
-- 2. Display all departments
-- ----------------------------------------------------------

SELECT *
FROM departments;

-- ----------------------------------------------------------
-- 3. Display all projects
-- ----------------------------------------------------------

SELECT *
FROM projects;

-- ----------------------------------------------------------
-- 4. Display only employee first names
-- ----------------------------------------------------------

SELECT first_name
FROM employees;

-- ----------------------------------------------------------
-- 5. Display first and last names
-- ----------------------------------------------------------

SELECT first_name,
       last_name
FROM employees;

-- ----------------------------------------------------------
-- 6. Display employee email addresses
-- ----------------------------------------------------------

SELECT email
FROM employees;

-- ----------------------------------------------------------
-- 7. Display employee salary
-- ----------------------------------------------------------

SELECT salary
FROM employees;

-- ----------------------------------------------------------
-- 8. Display employee name and salary
-- ----------------------------------------------------------

SELECT first_name,
       salary
FROM employees;

-- ----------------------------------------------------------
-- 9. Display department IDs (duplicates included)
-- ----------------------------------------------------------

SELECT department_id
FROM employees;

-- ----------------------------------------------------------
-- 10. Display unique department IDs
-- ----------------------------------------------------------

SELECT DISTINCT department_id
FROM employees;

-- ----------------------------------------------------------
-- 11. Display all unique department locations
-- ----------------------------------------------------------

SELECT DISTINCT location
FROM departments;

-- ----------------------------------------------------------
-- 12. Display employee names with hire dates
-- ----------------------------------------------------------

SELECT first_name,
       hire_date
FROM employees;

-- ----------------------------------------------------------
-- 13. Display salary after adding 5000
-- ----------------------------------------------------------

SELECT first_name,
       salary,
       salary + 5000 AS revised_salary
FROM employees;

-- ----------------------------------------------------------
-- 14. Display annual salary
-- ----------------------------------------------------------

SELECT first_name,
       salary,
       salary * 12 AS annual_salary
FROM employees;

-- ----------------------------------------------------------
-- 15. Display complete employee details
-- ----------------------------------------------------------

SELECT employee_id,
       first_name,
       last_name,
       email,
       phone,
       hire_date,
       salary,
       department_id
FROM employees;