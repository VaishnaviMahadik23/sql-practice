USE company_db;

-- Basic CTE
WITH high_salary AS (
    SELECT *
    FROM employees
    WHERE salary >= 60000
)
SELECT *
FROM high_salary;

-- CTE with aggregation
WITH department_salary AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department_id
)
SELECT *
FROM department_salary;

-- CTE with JOIN
WITH employee_details AS (
    SELECT
        e.employee_id,
        e.first_name,
        e.salary,
        d.department_name
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
)
SELECT *
FROM employee_details
WHERE salary > 60000;

-- Multiple CTEs
WITH
dept_stats AS (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
),
high_paid AS (
    SELECT *
    FROM employees
    WHERE salary > 60000
)
SELECT h.employee_id, h.first_name, h.salary, d.avg_salary
FROM high_paid h
JOIN dept_stats d
    ON h.department_id = d.department_id;

-- Recursive CTE example
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 10
)
SELECT * FROM numbers;
