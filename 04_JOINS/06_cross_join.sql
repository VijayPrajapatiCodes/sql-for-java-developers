-- ===========================================
-- CROSS JOIN
-- ===========================================

USE sql_backend;

-- Employee × Department

SELECT
e.name,
d.department_name
FROM employee e
CROSS JOIN department d;

-- Product Variants

CREATE TABLE colors(
    color VARCHAR(20)
);

INSERT INTO colors VALUES
('Red'),
('Blue'),
('Black');

CREATE TABLE sizes(
    size VARCHAR(10)
);

INSERT INTO sizes VALUES
('S'),
('M'),
('L'),
('XL');

SELECT
c.color,
s.size
FROM colors c
CROSS JOIN sizes s;