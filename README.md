# Student Course Management System

An Oracle APEX database application developed for the **Database Systems** course during an Erasmus+ study period at Rzeszów University of Technology.

The application manages students, courses, enrollments and academic results through a responsive Oracle APEX interface.

## Application preview

### Management dashboard

The dashboard combines summary cards, enrollment and pass/fail charts, and the highest student results.

![Student Management Dashboard](screenshots/dashboard.png)

### Student results

The interactive report supports searching, sorting and exporting joined student, course, grade and status data.

![Student Results](screenshots/student-results.png)

## Features

- Create, view, update and delete students
- Create, view, update and delete courses
- Enroll students in courses
- Record grades and calculate pass/fail status automatically
- Search, filter, sort and export interactive reports
- View student results in a joined report
- Dashboard summary cards for students, courses and enrollments
- Enrollment-by-course and pass/fail charts
- Display the highest student results
- Oracle APEX account authentication

## Technologies

- Oracle Database
- Oracle SQL
- PL/SQL
- Oracle APEX 26.1
- APEX Universal Theme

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

## Repository structure

```text
.
├── apex/
│   └── application-export.sql
├── database/
│   ├── schema.sql
│   ├── sample-data.sql
│   ├── upgrade.sql
│   └── useful-queries.sql
├── screenshots/
│   ├── dashboard.png
│   ├── student-results.png
│   ├── student-performance.png
│   ├── course-statistics.png
│   ├── enrollment-audit.png
│   └── upgrade-results.png
└── README.md
```

## Installation

### 1. Prepare the database

Open **SQL Workshop → SQL Scripts** in your Oracle APEX workspace and run:

1. `database/schema.sql`
2. `database/sample-data.sql`

The schema script creates the three tables, their relationships, validation constraints, indexes and a trigger that derives `PASSED` or `FAILED` from the grade.

### 2. Import the APEX application

1. Open **App Builder**
2. Select **Import**
3. Upload `apex/application-export.sql`
4. Follow the import wizard
5. Install and run the application

The export was generated from application **207335** with Oracle APEX **26.1.0**. When importing into another workspace, APEX can assign a different application ID.

## Optional database upgrade

For an existing installation, run `database/upgrade.sql` from **SQL Workshop → SQL Scripts**. The upgrade preserves existing students, courses and enrollments and adds:

- Automatic `PASSED` / `FAILED` status calculation
- Enrollment insert, update and delete audit history
- `STUDENT_PERFORMANCE` analytical view
- `COURSE_STATISTICS` analytical view
- Reusable `STUDENT_COURSE_PKG` PL/SQL package
- Functions for student averages, pass rates and course averages
- A validated procedure for updating grades

After running the script, use its verification queries to inspect the new views, package results and audit records.

## Main application pages

| Page | Purpose |
|---|---|
| Home | Navigation and introduction |
| Students Report / Form | Student CRUD operations |
| Courses Report / Form | Course CRUD operations |
| Enrollments Report / Form | Enrollment and grade management |
| Student Results | Joined and sortable academic results |
| Dashboard | Summary cards, charts and top results |
| Login | Oracle APEX authentication |

## Advanced database objects

| Object | Type | Purpose |
|---|---|---|
| `TRG_SET_ENROLLMENT_STATUS` | Trigger | Derives the result from the grade |
| `ENROLLMENT_AUDIT` | Table | Stores enrollment change history |
| `TRG_ENROLLMENT_AUDIT` | Trigger | Writes audit records automatically |
| `STUDENT_PERFORMANCE` | View | Calculates student averages and pass rates |
| `COURSE_STATISTICS` | View | Aggregates course grade statistics |
| `STUDENT_COURSE_PKG` | PL/SQL package | Provides reusable academic business logic |

### Student performance analytics

The analytical view calculates course totals, average grades and pass rates for every student.

![Student Performance View](screenshots/student-performance.png)

### Course statistics

The course view summarizes enrollment totals and grade statistics.

![Course Statistics View](screenshots/course-statistics.png)

### Enrollment audit trail

The audit trigger records the previous and new grade/status together with the APEX user and timestamp. This example shows a grade change from 49 to 51 and the automatic status transition from `FAILED` to `PASSED`.

![Enrollment Audit Trail](screenshots/enrollment-audit.png)

### Upgrade verification

The complete upgrade creates the audit table, triggers, analytical views, PL/SQL package and index without replacing existing application data.

![Database Upgrade Results](screenshots/upgrade-results.png)

## Business rules

- Student email addresses must be unique.
- ECTS values must be between 1 and 30.
- Grades must be between 0 and 100.
- A student can enroll in the same course only once.
- Grades of 50 or higher receive `PASSED`; lower grades receive `FAILED`.
- Deleting a student or course also removes its related enrollment records.

## Author

**Ersin Şimşek**  
Computer Engineering — Erasmus+ Student  
Rzeszów University of Technology, 2026

This repository was prepared as an educational database application project.
