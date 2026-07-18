-- ===========================================
-- Student Table with Constraints
-- ===========================================

CREATE TABLE student (

    id INT AUTO_INCREMENT PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    age INT CHECK(age >= 18),

    status VARCHAR(20) DEFAULT 'ACTIVE'

);