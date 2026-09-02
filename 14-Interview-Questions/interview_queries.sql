USE company_db;

-- 1. Second highest salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 2. Employee(s) with the highest salary
SELECT *
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 3. Employees earning above average
SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 4. Department-wise maximum salary
SELECT department_id, MAX(salary) AS max_salary
FROM employees
GROUP BY department_id;

-- 5. Department-wise employee count
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

-- 6. Departments having more than one employee
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1;

-- 7. Employees with no project
SELECT e.*
FROM employees e
LEFT JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
WHERE ep.employee_id IS NULL;

-- 8. Employees working on the Online Banking System
SELECT e.first_name, e.last_name
FROM employees e
JOIN employee_projects ep ON e.employee_id = ep.employee_id
JOIN projects p ON ep.project_id = p.project_id
WHERE p.project_name = 'Online Banking System';

-- 9. Duplicate emails
SELECT email, COUNT(*) AS occurrences
FROM employees
GROUP BY email
HAVING COUNT(*) > 1;

-- 10. Highest salary in each department
SELECT e.*
FROM employees e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- 11. Top 3 salaries
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- 12. Employees hired before the average hire date
SELECT *
FROM employees
WHERE hire_date < (SELECT AVG(hire_date) FROM employees);
