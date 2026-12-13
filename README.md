[English](README.md) | [Türkçe](README.tr.md) | [Deutsch](README.de.md)

# Student Course Management System

## Project Background

I developed this project for the Database Systems course during my Erasmus+ studies at Rzeszów University of Technology in Poland.

The application provides a central system for managing student information, course enrolments and academic results. It combines relational database design, data management and reporting in an Oracle APEX application.

Oracle Database, SQL and PL/SQL provide the data layer. Oracle APEX 26.1.0 and the Universal Theme provide the application interface.

## Features

- Create, view, edit and delete students and courses. Manage enrolments and grades with Oracle APEX account authentication.
- Explore joined results in interactive reports with search, sorting and export. The dashboard shows counts, enrolment and pass/fail charts, and top grades.

## Screenshots

![Management dashboard](screenshots/dashboard.png)

![Student results](screenshots/student-results.png)

[Student performance view](screenshots/student-performance.png)

[Course statistics](screenshots/course-statistics.png)

[Enrollment audit trail](screenshots/enrollment-audit.png)

[Database upgrade verification](screenshots/upgrade-results.png)

## Database model

```mermaid
erDiagram
    STUDENTS ||--o{ ENROLLMENTS : has
    COURSES ||--o{ ENROLLMENTS : contains
    STUDENTS {
        NUMBER student_id PK
        VARCHAR2 first_name
        VARCHAR2 last_name
        VARCHAR2 email UK
    }
    COURSES {
        NUMBER course_id PK
        VARCHAR2 course_name
        NUMBER ects
    }
    ENROLLMENTS {
        NUMBER enrollment_id PK
        NUMBER student_id FK
        NUMBER course_id FK
        NUMBER grade
        VARCHAR2 status
    }
```

Student emails and student/course pairs are unique. ECTS values are 1–30. Grades are 0–100 and a grade of 50 or higher passes. Deleting a student or course cascades to the related enrolments.

[Example queries](database/useful-queries.sql)

## Installation

1. In the Oracle APEX workspace, open **SQL Workshop → SQL Scripts**. Run the schema, then the sample data.
   - [`database/schema.sql`](database/schema.sql)
   - [`database/sample-data.sql`](database/sample-data.sql)
2. In **App Builder → Import**, upload the SQL export, follow the wizard, install the application and run it. The export came from application 207335 on APEX 26.1.0. Your workspace may assign a different ID. [`apex/application-export.sql`](apex/application-export.sql)

## Optional database upgrade

Run the upgrade script from **SQL Workshop → SQL Scripts** for an existing installation. It adds the audit log, analytical views and a PL/SQL package while retaining existing student, course and enrolment records. Use the verification queries in the script to check the new objects. [`database/upgrade.sql`](database/upgrade.sql)

| Database object | Purpose |
| --- | --- |
| `TRG_ENROLLMENT_STATUS` / `TRG_SET_ENROLLMENT_STATUS` | Derives the result from the grade. |
| `ENROLLMENT_AUDIT` / `TRG_ENROLLMENT_AUDIT` | Records enrollment changes. |
| `STUDENT_PERFORMANCE` / `COURSE_STATISTICS` | Provides student and course analytics. |
| `STUDENT_COURSE_PKG` | Provides averages, pass rates and a validated grade update. |
