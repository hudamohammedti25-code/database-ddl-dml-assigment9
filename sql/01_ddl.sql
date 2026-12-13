-- DDL (Data Definition Language): defines the structure of the database

-- Start clean so the script can be run again. This removes only this demo database.
DROP DATABASE IF EXISTS pbp_session9_db;
CREATE DATABASE pbp_session9_db;
USE pbp_session9_db;

-- CREATE: three related tables
CREATE TABLE students (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  student_no VARCHAR(20)  NOT NULL UNIQUE,
  name       VARCHAR(100) NOT NULL,
  email      VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE courses (
  id      INT AUTO_INCREMENT PRIMARY KEY,
  code    VARCHAR(10)  NOT NULL UNIQUE,
  title   VARCHAR(150) NOT NULL,
  credits TINYINT      NOT NULL CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE enrollments (
  student_id INT NOT NULL,
  course_id  INT NOT NULL,
  score      DECIMAL(5,2) NULL CHECK (score BETWEEN 0 AND 100),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
  FOREIGN KEY (course_id)  REFERENCES courses(id)  ON DELETE CASCADE
);

-- ALTER: change an existing table
ALTER TABLE students ADD COLUMN phone VARCHAR(20) NULL;
ALTER TABLE students MODIFY COLUMN name VARCHAR(150) NOT NULL;

-- CREATE INDEX: speed up searching by name
CREATE INDEX idx_students_name ON students(name);

-- RENAME, TRUNCATE and DROP, shown on a temporary table
CREATE TABLE temp_notes (id INT AUTO_INCREMENT PRIMARY KEY, note VARCHAR(100));
RENAME TABLE temp_notes TO old_notes;
TRUNCATE TABLE old_notes;
DROP TABLE old_notes;

SHOW TABLES;
DESCRIBE students;
