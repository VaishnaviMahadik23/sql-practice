USE company_db;

DROP VIEW IF EXISTS employee_department_view;
CREATE VIEW employee_department_view AS
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.salary,
    d.department_name,
    d.location
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

SELECT * FROM employee_department_view;

DROP VIEW IF EXISTS high_salary_employees;
CREATE VIEW high_salary_employees AS
SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary >= 60000;

SELECT * FROM high_salary_employees;

CREATE OR REPLACE VIEW employee_salary_view AS
SELECT employee_id, first_name, last_name, salary,
       salary * 12 AS annual_salary
FROM employees;

SELECT * FROM employee_salary_view;

SHOW FULL TABLES WHERE Table_type = 'VIEW';

DROP VIEW IF EXISTS employee_salary_view;
