USE company_db;

-- Create a normal index
CREATE INDEX idx_employee_salary ON employees(salary);

-- Create an index for hire date
CREATE INDEX idx_employee_hire_date ON employees(hire_date);

-- Create a composite index
CREATE INDEX idx_employee_department_salary
ON employees(department_id, salary);

-- Create a unique index
CREATE UNIQUE INDEX idx_employee_email
ON employees(email);

-- Inspect indexes
SHOW INDEX FROM employees;

-- Inspect query execution
EXPLAIN SELECT *
FROM employees
WHERE department_id = 2 AND salary > 50000;

-- Drop indexes
DROP INDEX idx_employee_salary ON employees;
DROP INDEX idx_employee_hire_date ON employees;
DROP INDEX idx_employee_department_salary ON employees;
DROP INDEX idx_employee_email ON employees;
