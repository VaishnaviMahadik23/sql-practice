USE company_db;

DROP PROCEDURE IF EXISTS GetAllEmployees;
DELIMITER //

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM employees;
END //

DELIMITER ;

CALL GetAllEmployees();

DROP PROCEDURE IF EXISTS GetEmployeesByDepartment;
DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_id INT)
BEGIN
    SELECT *
    FROM employees
    WHERE department_id = dept_id;
END //

DELIMITER ;

CALL GetEmployeesByDepartment(2);

DROP PROCEDURE IF EXISTS GetAverageSalary;
DELIMITER //

CREATE PROCEDURE GetAverageSalary(OUT avg_salary DECIMAL(10,2))
BEGIN
    SELECT AVG(salary) INTO avg_salary
    FROM employees;
END //

DELIMITER ;

CALL GetAverageSalary(@average_salary);
SELECT @average_salary AS average_salary;

DROP PROCEDURE IF EXISTS IncreaseSalary;
DELIMITER //

CREATE PROCEDURE IncreaseSalary(INOUT amount DECIMAL(10,2))
BEGIN
    SET amount = amount + 5000;
END //

DELIMITER ;

SET @salary_amount = 55000;
CALL IncreaseSalary(@salary_amount);
SELECT @salary_amount AS updated_amount;
