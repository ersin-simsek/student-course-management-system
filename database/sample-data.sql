-- Sample data for demonstration and testing

INSERT INTO students (first_name, last_name, email)
VALUES ('Anna', 'Kowalska', 'anna.kowalska@example.com');
INSERT INTO students (first_name, last_name, email)
VALUES ('Piotr', 'Nowak', 'piotr.nowak@example.com');
INSERT INTO students (first_name, last_name, email)
VALUES ('Maria', 'Wisniewska', 'maria.wisniewska@example.com');
INSERT INTO students (first_name, last_name, email)
VALUES ('Jakub', 'Wojcik', 'jakub.wojcik@example.com');
INSERT INTO students (first_name, last_name, email)
VALUES ('Zofia', 'Kaminska', 'zofia.kaminska@example.com');
INSERT INTO students (first_name, last_name, email)
VALUES ('Marek', 'Lewandowski', 'marek.lewandowski@example.com');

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
