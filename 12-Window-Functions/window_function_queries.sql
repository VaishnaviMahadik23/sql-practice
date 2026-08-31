USE company_db;

-- ROW_NUMBER
SELECT
    employee_id,
    first_name,
    department_id,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

-- RANK
SELECT
    employee_id,
    first_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- DENSE_RANK
SELECT
    employee_id,
    first_name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

-- Ranking within each department
SELECT
    employee_id,
    first_name,
    department_id,
    salary,
    RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;

-- Running total
SELECT
    employee_id,
    first_name,
    salary,
    SUM(salary) OVER (
        ORDER BY employee_id
    ) AS running_salary_total
FROM employees;

-- Department average without GROUP BY
SELECT
    employee_id,
    first_name,
    department_id,
    salary,
    AVG(salary) OVER (
        PARTITION BY department_id
    ) AS department_average
FROM employees;

-- LAG
SELECT
    employee_id,
    first_name,
    salary,
    LAG(salary) OVER (ORDER BY employee_id) AS previous_salary
FROM employees;

-- LEAD
SELECT
    employee_id,
    first_name,
    salary,
    LEAD(salary) OVER (ORDER BY employee_id) AS next_salary
FROM employees;
