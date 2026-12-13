-- DML (Data Manipulation Language): works with the data inside the tables
USE pbp_session9_db;

-- INSERT (the students other than the author are fictional sample data)
INSERT INTO students (student_no, name, email, phone) VALUES
  ('20250040220', 'Huda Mohammed Shueai Gamil Mohammed', 'huda@example.com', NULL),
  ('S002', 'Sample Student A', 'student.a@example.com', '0800000001'),
  ('S003', 'Sample Student B', 'student.b@example.com', NULL);

INSERT INTO courses (code, title, credits) VALUES
  ('PBP', 'Platform Based Programming', 3),
  ('SE',  'Software Engineering', 3),
  ('DB',  'Database Systems', 2);

INSERT INTO enrollments (student_id, course_id, score) VALUES
  (1, 1, 90), (1, 2, 88), (2, 1, 75), (3, 3, NULL);

-- SELECT: all rows
SELECT * FROM students;

-- SELECT with JOIN across three tables
SELECT s.name, c.title, e.score
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses  c ON c.id = e.course_id
ORDER BY s.name, c.title;

-- UPDATE
UPDATE enrollments SET score = 80 WHERE student_id = 2 AND course_id = 1;
SELECT * FROM enrollments WHERE student_id = 2;

-- DELETE (the related enrollment is removed by ON DELETE CASCADE)
DELETE FROM students WHERE student_no = 'S003';
SELECT * FROM students;
SELECT * FROM enrollments;

-- SELECT with aggregation
SELECT c.code, COUNT(*) AS total_students, ROUND(AVG(e.score), 2) AS average_score
FROM enrollments e
JOIN courses c ON c.id = e.course_id
GROUP BY c.code
ORDER BY c.code;
