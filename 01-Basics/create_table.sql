USE company_db;

-- =============================================
-- Table: departments
-- Description: Stores department information
-- =============================================

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);



-- =============================================
-- Table: employees
-- Description: Stores employee details
-- =============================================

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) DEFAULT 0,
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- =============================================
-- Table: projects
-- Description: Stores company projects
-- =============================================

CREATE TABLE projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE
);


-- =============================================
-- Table: employee_projects
-- Description: Maps employees to projects
-- =============================================

CREATE TABLE employee_projects (

    employee_id INT,

    project_id INT,

    PRIMARY KEY (employee_id, project_id),

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    FOREIGN KEY (project_id)
        REFERENCES projects(project_id)

);


