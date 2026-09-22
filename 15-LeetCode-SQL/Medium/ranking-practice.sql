-- Practice Template
-- Problem: Department-wise employee ranking
-- Difficulty: Medium

SELECT
    employee_id,
    first_name,
    department_id,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;
