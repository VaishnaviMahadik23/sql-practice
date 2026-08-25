USE company_db;

-- Employees earning above average salary
SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Highest-paid employee
SELECT *
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- Employees in the IT department
SELECT *
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Information Technology'
);

-- Employees whose department is in Mumbai or Pune
SELECT *
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location IN ('Mumbai', 'Pune')
);

-- EXISTS
SELECT d.department_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- NOT EXISTS
SELECT d.department_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- Correlated subquery: employees earning above their department average
SELECT e.employee_id, e.first_name, e.salary, e.department_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- Subquery in FROM
SELECT department_id, avg_salary
FROM (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
) AS dept_summary;
