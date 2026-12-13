[English](README.md) | [Türkçe](README.tr.md) | [Deutsch](README.de.md)

# Student Course Management System

## Projekthintergrund

Dieses Projekt habe ich im Rahmen des Datenbankkurses während meines Erasmus+-Studiums an der Rzeszów University of Technology in Polen entwickelt.

Die Anwendung ermöglicht die zentrale Verwaltung von Studierenden, Kursanmeldungen und akademischen Leistungen. Sie verbindet relationales Datenbankdesign, Datenverwaltung und Berichterstellung in einer Oracle-APEX-Anwendung.

Oracle Database, SQL und PL/SQL bilden die Datenschicht. Die Oberfläche verwendet Oracle APEX 26.1.0 und das Universal Theme.

## Funktionen

- Studierende und Kurse anlegen, anzeigen, bearbeiten und löschen. Kursanmeldungen und Noten verwalten. Die Anmeldung erfolgt über ein Oracle-APEX-Konto.
- Verknüpfte Ergebnisse in interaktiven Berichten durchsuchen, sortieren und exportieren. Das Dashboard zeigt Kennzahlen, Kursanmeldungen, Bestehensquoten und die besten Ergebnisse.

## Screenshots

![Verwaltungsdashboard](screenshots/dashboard.png)

![Studienergebnisse](screenshots/student-results.png)

[Ansicht der Studienleistungen](screenshots/student-performance.png)

[Kursstatistiken](screenshots/course-statistics.png)

[Änderungsprotokoll der Kursanmeldungen](screenshots/enrollment-audit.png)

[Prüfung der Datenbankerweiterung](screenshots/upgrade-results.png)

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

E-Mail-Adressen von Studierenden und Kombinationen aus Studierenden und Kursen sind eindeutig. Gültig sind 1–30 ECTS-Punkte und Noten von 0–100. Ab 50 Punkten gilt ein Kurs als bestanden. Beim Löschen eines Kurses oder eines Studierenden werden die zugehörigen Anmeldungen mitgelöscht.

[Beispielabfragen](database/useful-queries.sql)

## Installation

1. Im Oracle-APEX-Arbeitsbereich **SQL Workshop → SQL Scripts** öffnen. Zuerst das Schema und dann die Beispieldaten ausführen.
   - [`database/schema.sql`](database/schema.sql)
   - [`database/sample-data.sql`](database/sample-data.sql)
2. Unter **App Builder → Import** den SQL-Export hochladen, dem Assistenten folgen, die Anwendung installieren und starten. Der Export stammt aus Anwendung 207335 in APEX 26.1.0. Der neue Arbeitsbereich kann eine andere Anwendungs-ID vergeben. [`apex/application-export.sql`](apex/application-export.sql)

## Optionale Datenbankerweiterung

Für eine bestehende Installation das Erweiterungsskript unter **SQL Workshop → SQL Scripts** ausführen. Es ergänzt ein Änderungsprotokoll, analytische Ansichten und ein PL/SQL-Paket. Die vorhandenen Datensätze bleiben erhalten. Die Prüf-Abfragen des Skripts zeigen die neuen Datenbankobjekte. [`database/upgrade.sql`](database/upgrade.sql)

| Datenbankobjekt | Funktion |
| --- | --- |
| `TRG_ENROLLMENT_STATUS` / `TRG_SET_ENROLLMENT_STATUS` | Leitet das Ergebnis aus der Note ab. |
| `ENROLLMENT_AUDIT` / `TRG_ENROLLMENT_AUDIT` | Protokolliert Änderungen an Kursanmeldungen. |
| `STUDENT_PERFORMANCE` / `COURSE_STATISTICS` | Liefert Auswertungen zu Studierenden und Kursen. |
| `STUDENT_COURSE_PKG` | Bietet Durchschnittswerte, Bestehensquoten und eine validierte Notenänderung. |
