-- Student results
SELECT
    s.first_name || ' ' || s.last_name AS student_name,
    c.course_name,
    c.ects,
    e.grade,
    e.status
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
ORDER BY e.grade DESC;

-- Number of enrollments for each course
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY c.course_name;

-- Pass/fail distribution
SELECT
    status,
    COUNT(*) AS total
FROM enrollments
GROUP BY status
ORDER BY status;

-- Average grade for each course
SELECT
    c.course_name,
    ROUND(AVG(e.grade), 2) AS average_grade
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.course_id
GROUP BY c.course_name
ORDER BY average_grade DESC NULLS LAST;
