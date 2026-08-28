USE company_db;

-- Example table with constraints
DROP TABLE IF EXISTS constraint_demo;

CREATE TABLE constraint_demo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    city VARCHAR(50) DEFAULT 'Pune',
    department_id INT,
    CONSTRAINT fk_demo_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

INSERT INTO constraint_demo (name, email, age, department_id)
VALUES ('Demo User', 'demo@company.com', 22, 2);

SELECT * FROM constraint_demo;

-- Add a constraint using ALTER TABLE
ALTER TABLE constraint_demo
ADD CONSTRAINT chk_name_length CHECK (CHAR_LENGTH(name) >= 3);

-- Remove the demo table after practice
DROP TABLE constraint_demo;
