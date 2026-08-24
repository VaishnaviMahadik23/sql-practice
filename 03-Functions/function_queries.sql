USE company_db;

-- Aggregate Functions
SELECT COUNT(*) AS total_employees FROM employees;
SELECT SUM(salary) AS total_salary FROM employees;
SELECT AVG(salary) AS average_salary FROM employees;
SELECT MIN(salary) AS minimum_salary FROM employees;
SELECT MAX(salary) AS maximum_salary FROM employees;

-- String Functions
SELECT first_name, UPPER(first_name) AS uppercase_name FROM employees;
SELECT first_name, LOWER(first_name) AS lowercase_name FROM employees;
SELECT first_name, last_name, CONCAT(first_name, ' ', last_name) AS full_name FROM employees;
SELECT first_name, LENGTH(first_name) AS name_length FROM employees;
SELECT first_name, SUBSTRING(first_name, 1, 3) AS first_three_chars FROM employees;

-- Numeric Functions
SELECT salary, ROUND(salary / 1000, 1) AS salary_in_thousands FROM employees;
SELECT salary, CEIL(salary / 1000) AS ceiling_value FROM employees;
SELECT salary, FLOOR(salary / 1000) AS floor_value FROM employees;
SELECT employee_id, MOD(employee_id, 2) AS remainder FROM employees;

-- Date Functions
SELECT employee_id, hire_date, YEAR(hire_date) AS hire_year FROM employees;
SELECT employee_id, MONTH(hire_date) AS hire_month FROM employees;
SELECT employee_id, DATEDIFF(CURDATE(), hire_date) AS days_since_hiring FROM employees;

-- CASE
SELECT first_name, salary,
CASE
    WHEN salary >= 80000 THEN 'High'
    WHEN salary >= 60000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employees;

-- Aggregate with GROUP BY
SELECT department_id, COUNT(*) AS employee_count, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;
