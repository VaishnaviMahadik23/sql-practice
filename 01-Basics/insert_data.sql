
---- Insert Departments
INSERT INTO departments (department_name, location)
VALUES
('Human Resources', 'Pune'),
('Information Technology', 'Mumbai'),
('Finance', 'Nashik'),
('Marketing', 'Nagpur'),
('Sales', 'Ahmednagar');


------- Insert Employees
INSERT INTO employees
(first_name, last_name, email, phone, hire_date, salary, department_id)
VALUES
('Rahul', 'Sharma', 'rahul@company.com', '9876543210', '2023-01-10', 55000.00, 2),
('Sneha', 'Patil', 'sneha@company.com', '9876543211', '2022-07-15', 62000.00, 1),
('Priya', 'Joshi', 'amit@company.com', '9876543212', '2024-03-20', 48000.00, 2),
('Shrutika', 'Ransing', 'priya@company.com', '9876543213', '2021-11-18', 70000.00, 3),
('Vaishnavi', 'Mahadik', 'rohan@company.com', '9876543214', '2020-05-12', 85000.00, 4);


----- Insert Projects
INSERT INTO projects
(project_name, start_date, end_date)
VALUES
('Inventory Management System', '2025-01-01', '2025-06-30'),

('Online Banking System', '2025-02-15', '2025-12-31'),

('HR Management Portal', '2025-03-01', '2025-08-31');



----- Map Employees to Projects
INSERT INTO employee_projects
(employee_id, project_id)
VALUES
(1,1),

(1,2),

(2,3),

(3,1),

(4,2),

(5,2);