-- Practice Template
-- Problem: Advanced analytical SQL practice
-- Difficulty: Hard

WITH ranked_employees AS (
    SELECT
        employee_id,
        first_name,
        department_id,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT *
FROM ranked_employees
WHERE salary_rank <= 2;
