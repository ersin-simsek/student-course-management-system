[English](README.md) | [Türkçe](README.tr.md) | [Deutsch](README.de.md)

# Student Course Management System

Dieses Projekt habe ich während meines Erasmus+-Studiums an der Rzeszów University of Technology in Polen für einen Datenbankkurs entwickelt.

Das Ziel war es, Studentendaten, Kursanmeldungen und Noten in einem System zu verwalten. Mit Oracle APEX habe ich eine Anwendung zur Verwaltung von Studierenden, Kursen und Noten sowie zur Anzeige von Berichten erstellt. Dadurch konnte ich praktische Erfahrungen mit relationalen Datenbanken und SQL sammeln.

![Kursstatistiken aus der analytischen Ansicht](screenshots/course-statistics.png)

## Was die Anwendung tut

- Studierende und Kurse anlegen, anzeigen, bearbeiten und löschen (die Anmeldung erfolgt über ein Oracle-APEX-Konto) und Kursanmeldungen sowie Noten verwalten.
- Ergebnisse in interaktiven Berichten ansehen, die sich durchsuchen, sortieren und exportieren lassen.
- Ein Dashboard fasst Gesamtzahlen, Anmeldungen, Bestehens- und Misserfolgszahlen und die höchsten Noten zusammen.

**Oracle APEX 26.1.0 · Oracle Database · SQL · PL/SQL**

## Datenbankmodell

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

E-Mail-Adressen von Studierenden und Kombinationen aus Studierenden und Kursen sind eindeutig. Gültig sind 1–30 ECTS-Punkte und Noten von 0–100; ab 50 Punkten gilt ein Kurs als bestanden. Beim Löschen eines Studierenden oder Kurses werden die zugehörigen Anmeldungen mitgelöscht. Beispielabfragen: [`database/useful-queries.sql`](database/useful-queries.sql)

## Installation

1. Im Oracle-APEX-Arbeitsbereich **SQL Workshop → SQL Scripts** öffnen und zuerst das Schema, dann die Beispieldaten ausführen.
   - [`database/schema.sql`](database/schema.sql)
   - [`database/sample-data.sql`](database/sample-data.sql)
2. Unter **App Builder → Import** den Anwendungsexport hochladen, dem Assistenten folgen, die Anwendung installieren und starten. [`apex/application-export.sql`](apex/application-export.sql) Der Export stammt aus Anwendung 207335 in APEX 26.1.0; der neue Arbeitsbereich kann eine andere ID vergeben.

## Optionale Datenbankerweiterung

Für eine bestehende Installation das Skript [`database/upgrade.sql`](database/upgrade.sql) unter **SQL Workshop → SQL Scripts** ausführen. Es behält die vorhandenen Studierenden, Kurse und Anmeldungen bei und ergänzt ein Änderungsprotokoll, analytische Ansichten und ein PL/SQL-Paket. Die Prüf-Abfragen am Ende des Skripts kontrollieren die neuen Objekte.

| Datenbankobjekt | Funktion |
| --- | --- |
| `TRG_ENROLLMENT_STATUS` | Leitet das Ergebnis aus der Note ab. |
| `ENROLLMENT_AUDIT` / `TRG_ENROLLMENT_AUDIT` | Protokolliert Änderungen an Kursanmeldungen. |
| `STUDENT_PERFORMANCE` / `COURSE_STATISTICS` | Liefert Auswertungen zu Studierenden und Kursen. |
| `STUDENT_COURSE_PKG` | Bietet Durchschnittswerte, Bestehensquoten und eine validierte Notenänderung. |

Die Beispieldaten verwenden Adressen mit `example.invalid`, und der Screenshot zeigt nur zusammengefasste Kursstatistiken.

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

[Notengrenzen nach dem Laden der Beispieldaten prüfen](database/test-grades.sql) · 49.99 → FAILED, 50 → PASSED, NULL → NULL
