USE company_db;

-- Basic transaction
START TRANSACTION;

UPDATE employees
SET salary = salary + 1000
WHERE employee_id = 1;

UPDATE employees
SET salary = salary - 1000
WHERE employee_id = 2;

COMMIT;

-- Rollback example
START TRANSACTION;

UPDATE employees
SET salary = salary + 5000
WHERE employee_id = 3;

ROLLBACK;

-- SAVEPOINT example
START TRANSACTION;

UPDATE employees SET salary = salary + 1000 WHERE employee_id = 1;
SAVEPOINT salary_update;

UPDATE employees SET salary = salary + 2000 WHERE employee_id = 2;

ROLLBACK TO SAVEPOINT salary_update;

COMMIT;

-- Check results
SELECT employee_id, first_name, salary
FROM employees;
