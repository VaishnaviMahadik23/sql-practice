USE company_db;

-- 1. Select all employees
SELECT * FROM employees;

-- 2. Employees with salary greater than 60000
SELECT * FROM employees WHERE salary > 60000;

-- 3. Employees in IT or Finance
SELECT * FROM employees WHERE department_id IN (2, 3);

-- 4. Salary between 50000 and 80000
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 80000;

-- 5. Names beginning with R
SELECT * FROM employees WHERE first_name LIKE 'R%';

-- 6. Employees hired after 2022
SELECT * FROM employees WHERE hire_date >= '2023-01-01';

-- 7. Sort by salary descending
SELECT * FROM employees ORDER BY salary DESC;

-- 8. Sort by department and salary
SELECT * FROM employees ORDER BY department_id ASC, salary DESC;

-- 9. Top 3 highest-paid employees
SELECT * FROM employees ORDER BY salary DESC LIMIT 3;

-- 10. Distinct department IDs
SELECT DISTINCT department_id FROM employees;

-- 11. Employees whose salary is not between 50000 and 80000
SELECT * FROM employees WHERE salary NOT BETWEEN 50000 AND 80000;

-- 12. Employees with salary >= 60000 and hired before 2024
SELECT * FROM employees
WHERE salary >= 60000 AND hire_date < '2024-01-01';
