-- Sample data for demonstration and testing

INSERT INTO students (first_name, last_name, email)
VALUES ('Demo', 'Student 01', 'student01@example.invalid');
INSERT INTO students (first_name, last_name, email)
VALUES ('Demo', 'Student 02', 'student02@example.invalid');
INSERT INTO students (first_name, last_name, email)
VALUES ('Demo', 'Student 03', 'student03@example.invalid');
INSERT INTO students (first_name, last_name, email)
VALUES ('Demo', 'Student 04', 'student04@example.invalid');
INSERT INTO students (first_name, last_name, email)
VALUES ('Demo', 'Student 05', 'student05@example.invalid');
INSERT INTO students (first_name, last_name, email)
VALUES ('Demo', 'Student 06', 'student06@example.invalid');

INSERT INTO courses (course_name, ects)
VALUES ('Database Systems', 6);
INSERT INTO courses (course_name, ects)
VALUES ('Web Applications Programming', 5);
INSERT INTO courses (course_name, ects)
VALUES ('Software Engineering', 6);
INSERT INTO courses (course_name, ects)
VALUES ('Computer Networks', 5);
INSERT INTO courses (course_name, ects)
VALUES ('Operating Systems', 5);
INSERT INTO courses (course_name, ects)
VALUES ('Artificial Intelligence', 6);

INSERT INTO enrollments (student_id, course_id, grade)
VALUES (1, 1, 88);
INSERT INTO enrollments (student_id, course_id, grade)
VALUES (2, 2, 74);
INSERT INTO enrollments (student_id, course_id, grade)
VALUES (3, 3, 92);
INSERT INTO enrollments (student_id, course_id, grade)
VALUES (4, 4, 45);
INSERT INTO enrollments (student_id, course_id, grade)
VALUES (5, 5, 67);
INSERT INTO enrollments (student_id, course_id, grade)
VALUES (6, 6, 39);

COMMIT;
