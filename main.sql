CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE specialties (
    id SERIAL PRIMARY KEY,
    spec_name VARCHAR(100) NOT NULL,
    dept_id INT REFERENCES departments(id) ON DELETE SET NULL
);


INSERT INTO departments (dept_name) VALUES
    ('Кафедра ИТ'),
    ('Кафедра Физики'),
    ('Кафедра Математики'); 

INSERT INTO specialties (spec_name, dept_id) VALUES
    ('Разработка ПО', 1),
    ('Квантовая механика', 2),     
    ('Искусственный интеллект', NULL),  
    ('Математический анализ', 1);  

SELECT departments.dept_name AS кафедра, specialties.spec_name AS специальность
FROM departments
INNER JOIN specialties ON departments.id = specialties.dept_id;

SELECT departments.dept_name AS кафедра, specialties.spec_name AS специальность
FROM departments
LEFT JOIN specialties ON departments.id = specialties.dept_id;

SELECT departments.dept_name AS кафедра, specialties.spec_name AS специальность
FROM departments
RIGHT JOIN specialties ON departments.id = specialties.dept_id;

SELECT departments.dept_name AS кафедра, specialties.spec_name AS специальность
FROM departments
FULL JOIN specialties ON departments.id = specialties.dept_id;