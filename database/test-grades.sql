-- Run after loading sample data. No permanent grade changes.
DECLARE
    v_id enrollments.enrollment_id%TYPE;
    v_status enrollments.status%TYPE;
    PROCEDURE check_grade(g NUMBER, expected VARCHAR2) IS
    BEGIN
        UPDATE enrollments SET grade = g WHERE enrollment_id = v_id
        RETURNING status INTO v_status;
        IF NVL(v_status, '-') <> NVL(expected, '-') THEN
            RAISE_APPLICATION_ERROR(-20001, 'Unexpected result for grade ' || g);
        END IF;
    END;
BEGIN
    SAVEPOINT grade_check;
    SELECT MIN(enrollment_id) INTO v_id FROM enrollments;
    IF v_id IS NULL THEN RAISE_APPLICATION_ERROR(-20002, 'Load sample data first'); END IF;
    check_grade(49.99, 'FAILED');
    check_grade(50, 'PASSED');
    check_grade(NULL, NULL);
    ROLLBACK TO grade_check;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO grade_check;
        RAISE;
END;
/
