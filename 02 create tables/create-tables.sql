-- Run this file while connected to postgresql_learning.

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    enrolled_on DATE DEFAULT CURRENT_DATE
);

INSERT INTO students (full_name, email)
VALUES ('Alex Johnson', 'alex@example.com');

SELECT * FROM students;
