[English](README.md) | [Türkçe](README.tr.md) | [Deutsch](README.de.md)

# Student Course Management System

I developed this project for a database course during my Erasmus+ studies at Rzeszów University of Technology in Poland.

The aim was to manage student information, course enrolments and grades in a single system. Using Oracle APEX, I created an application for managing students, courses and grades and viewing reports. This project gave me practical experience with relational database design and SQL.

![Course statistics from the analytical view](screenshots/course-statistics.png)

## What it does

- Create, view, edit and delete students and courses (sign-in uses an Oracle APEX account), and manage enrolments and grades.
- Look at the results in interactive reports that can be searched, sorted and exported.
- A dashboard summarises totals, enrolments, pass/fail results and the highest grades.

**Oracle APEX 26.1.0 · Oracle Database · SQL · PL/SQL**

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

Student emails and student/course pairs are unique. ECTS values are 1–30, grades are 0–100, and a grade of 50 or higher passes. Deleting a student or a course also deletes the related enrolments. Example queries: [`database/useful-queries.sql`](database/useful-queries.sql)

## Installation

1. In the Oracle APEX workspace, open **SQL Workshop → SQL Scripts** and run the schema, then the sample data.
   - [`database/schema.sql`](database/schema.sql)
   - [`database/sample-data.sql`](database/sample-data.sql)
2. In **App Builder → Import**, upload the application export, follow the wizard, install the application and run it. [`apex/application-export.sql`](apex/application-export.sql) The export came from application 207335 on APEX 26.1.0; your workspace may assign a different ID.

## Optional database upgrade

For an existing installation, run [`database/upgrade.sql`](database/upgrade.sql) from **SQL Workshop → SQL Scripts**. It keeps the existing students, courses and enrolments and adds an audit log, analytical views and a PL/SQL package. The verification queries at the end of the script check the new objects.

| Database object | Purpose |
| --- | --- |
| `TRG_ENROLLMENT_STATUS` | Derives the result from the grade. |
| `ENROLLMENT_AUDIT` / `TRG_ENROLLMENT_AUDIT` | Records enrolment changes. |
| `STUDENT_PERFORMANCE` / `COURSE_STATISTICS` | Provides student and course analytics. |
| `STUDENT_COURSE_PKG` | Provides averages, pass rates and a validated grade update. |

The sample data uses `example.invalid` addresses, and the screenshot shows only aggregated course statistics.

```mermaid
erDiagram
    STUDENTS ||--o{ ENROLLMENTS : has
    COURSES ||--o{ ENROLLMENTS : includes
    ENROLLMENTS {
        NUMBER enrollment_id PK
        NUMBER student_id FK
        NUMBER course_id FK
        NUMBER grade
        VARCHAR2 status
    }
```

[Check grade boundaries after loading sample data](database/test-grades.sql) · 49.99 → FAILED, 50 → PASSED, NULL → NULL
