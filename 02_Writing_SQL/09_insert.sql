-- ===========================================
-- Insert Records into Student Table
-- ===========================================

USE sql_backend;

-- Single Record

INSERT INTO student(name, age)
VALUES('Vijay', 21);

-- Multiple Records

INSERT INTO student(name, age)
VALUES
('Rahul', 22),
('Aman', 20),
('Rohit', 23);