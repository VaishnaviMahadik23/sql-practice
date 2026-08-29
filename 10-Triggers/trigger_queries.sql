USE company_db;

DROP TABLE IF EXISTS employee_audit;

CREATE TABLE employee_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    action_type VARCHAR(20),
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TRIGGER IF EXISTS after_employee_update;
DELIMITER //

CREATE TRIGGER after_employee_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO employee_audit
        (employee_id, action_type, old_salary, new_salary)
        VALUES
        (NEW.employee_id, 'UPDATE', OLD.salary, NEW.salary);
    END IF;
END //

DELIMITER ;

-- Test the trigger
UPDATE employees
SET salary = salary + 1000
WHERE employee_id = 1;

SELECT * FROM employee_audit;

-- BEFORE INSERT example
DROP TRIGGER IF EXISTS before_employee_insert;
DELIMITER //

CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.salary IS NULL THEN
        SET NEW.salary = 0;
    END IF;
END //

DELIMITER ;

DROP TRIGGER IF EXISTS before_employee_insert;
DROP TRIGGER IF EXISTS after_employee_update;
DROP TABLE IF EXISTS employee_audit;
