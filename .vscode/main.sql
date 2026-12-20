-- Agar pehle se table bani hui hai to hata do
DROP TABLE IF EXISTS departments;

-- Table create karo
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,  --values cant be null and it must be unique
    department_name VARCHAR(50) NOT NULL
);

-- Data insert karo
INSERT INTO departments (department_name)
VALUES
('Sales'),
('Support'),
('Warehouse');

-- Data dekho
SELECT * FROM departments;

DROP TABLE IF EXISTS employees

CREATE TABLE employees(

    employee_id SERIAL PRIMARY KEY,
    -- SERIAL automatically generates IDs (1, 2, 3...)
    -- PRIMARY KEY means the value must be unique and cannot be NULL

    first_name VARCHAR(50) NOT NULL,
    -- Employee's first name
    -- VARCHAR(50) allows up to 50 characters
    -- NOT NULL means the field is mandatory

    last_name VARCHAR(50) NOT NULL,
    -- Employee's last name
    -- Cannot be empty

    email VARCHAR(150) NOT NULL UNIQUE,
    -- Stores employee email address
    -- UNIQUE prevents duplicate emails
    -- NOT NULL makes email mandatory

    phone VARCHAR(20),
    -- Stores phone number
    -- Optional field

    bio TEXT,
    -- Stores large text descriptions
    -- TEXT has no practical length limit

    job_title VARCHAR(50) NOT NULL,
    -- Employee designation/job role
    -- Example: Software Engineer, Manager

    salary INT NOT NULL CHECK (salary > 0),
    -- Salary must be provided
    -- CHECK ensures salary is greater than 0

    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    -- TRUE = employee is active
    -- FALSE = employee is inactive
    -- DEFAULT TRUE means new employees are active by default

    hire_date DATE NOT NULL,
    -- Date when employee was hired

    last_login TIMESTAMP,
    -- Stores date and time of last login
    -- Optional field

    employee_status VARCHAR(20) NOT NULL DEFAULT 'active'
        CHECK (
            employee_status IN ('active', 'on_leave', 'terminated')
        ),
    -- Employee status can only be:
    -- active
    -- on_leave
    -- terminated

    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    -- Automatically stores record creation timestamp

    department_id INT REFERENCES departments(department_id),
    -- Foreign Key
    -- Connects employee to a department
    -- department_id must exist in departments table

    manager_id INT REFERENCES employees(employee_id)
    -- Self-referencing Foreign Key
    -- An employee's manager is also an employee
    -- Example: Employee 5 reports to Employee 1

);


INSERT INTO employees (
    first_name,
    last_name,
    email,
    phone,
    bio,
    job_title,
    salary,
    is_active,
    hire_date,
    last_login,
    employee_status,
    department_id,
    manager_id
)
VALUES
(
    'Poorvi',
    'Sharma',
    'poorvi@company.com',
    '9876543210',
    'Backend Developer Intern',
    'Backend Developer',
    50000,
    TRUE,
    '2026-01-15',
    NOW(),
    'active',
    1,
    NULL
),
(
    'Rahul',
    'Verma',
    'rahul@company.com',
    '9876543211',
    'Handles customer queries',
    'Support Executive',
    35000,
    TRUE,
    '2026-02-10',
    NOW(),
    'active',
    2,
    1
),
(
    'Aman',
    'Singh',
    'aman@company.com',
    '9876543212',
    'Manages warehouse operations',
    'Warehouse Manager',
    45000,
    TRUE,
    '2026-03-05',
    NOW(),
    'on_leave',
    3,
    1
);

SELECT * FROM employees;

SELECT * FROM departments

ALTER TABLE employees
ADD COLUMN internal_note VARCHAR(100) NOT NULL DEFAULT 'N/A';

SELECT * FROM employees;

ALTER TABLE employees
RENAME COLUMN internal_note TO hr_note;

SELECT * FROM employees;

ALTER TABLE employees
DROP COLUMN hr_note
--'sales' 1
--' tech' 2
-- 'product'3

-- VARCHAR is data type Ye text/string store karne ke liye use hota hai.
--NOT NULL ek constraint Is column me value dena compulsory hai. NULL (empty value) allow nahi hai.
--SERIAL SERIAL PostgreSQL me ek special data type hai jo automatically numbers generate karta hai. yeh sirf int data type hi hota hai 


--- theses all are DDL (DATA DEFINITION LANGUAGE) is used to create, modify, and delete database objects such as tables, schemas, and indexes. Examples include CREATE, ALTER, DROP, and TRUNCATE.



----- DDL-------------------------------
---------------------------------------



