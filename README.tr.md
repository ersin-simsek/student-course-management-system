[English](README.md) | [Türkçe](README.tr.md) | [Deutsch](README.de.md)

# Student Course Management System

Bu projeyi Polonya'daki Erasmus+ eğitimim sırasında Rzeszów University of Technology'de aldığım veri tabanı dersi kapsamında geliştirdim.

Projenin amacı öğrenci bilgilerini, ders kayıtlarını ve notları tek bir sistem üzerinden yönetebilmekti. Oracle APEX kullanarak öğrencilerin ve derslerin kaydedilebildiği, notların takip edilebildiği ve çeşitli raporların görüntülenebildiği bir uygulama hazırladım. Bu proje sayesinde ilişkisel veri tabanı tasarımı ve SQL konularını uygulamalı olarak çalışma fırsatı buldum.

![Analitik görünümde ders istatistikleri](screenshots/course-statistics.png)

## Uygulama ne yapıyor?

- Öğrenci ve ders kayıtlarını oluşturma, görüntüleme, düzenleme ve silme (giriş bir Oracle APEX hesabıyla yapılır); ders kayıtları ve notları yönetme.
- Sonuçları arama, sıralama ve dışa aktarma yapılabilen etkileşimli raporlarda inceleme.
- Toplamları, ders kayıtlarını, geçme/kalma durumlarını ve en yüksek notları özetleyen bir gösterge paneli.

**Oracle APEX 26.1.0 · Oracle Database · SQL · PL/SQL**

## Veri tabanı modeli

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

Öğrenci e-posta adresleri ve öğrenci/ders çiftleri benzersizdir. AKTS değerleri 1–30, notlar 0–100 aralığındadır ve 50 üzeri not geçer sayılır. Öğrenci veya ders silindiğinde ilgili ders kayıtları da silinir. Örnek sorgular: [`database/useful-queries.sql`](database/useful-queries.sql)

## Kurulum

1. Oracle APEX çalışma alanında **SQL Workshop → SQL Scripts** bölümünü açın; önce şemayı, ardından örnek veriyi çalıştırın.
   - [`database/schema.sql`](database/schema.sql)
   - [`database/sample-data.sql`](database/sample-data.sql)
2. **App Builder → Import** bölümünde uygulama dışa aktarımını yükleyin, sihirbazı izleyerek uygulamayı kurun ve çalıştırın. [`apex/application-export.sql`](apex/application-export.sql) Dosya, APEX 26.1.0 üzerinde 207335 numaralı uygulamadan alındı; yeni çalışma alanı farklı bir kimlik verebilir.

## İsteğe bağlı veri tabanı yükseltmesi

Mevcut bir kurulumda [`database/upgrade.sql`](database/upgrade.sql) betiğini **SQL Workshop → SQL Scripts** bölümünden çalıştırın. Betik mevcut öğrenci, ders ve ders kayıtlarını korur; değişiklik günlüğü, analitik görünümler ve bir PL/SQL paketi ekler. Betiğin sonundaki doğrulama sorguları yeni nesneleri kontrol eder.

| Veri tabanı nesnesi | İşlev |
| --- | --- |
| `TRG_ENROLLMENT_STATUS` | Not üzerinden sonucu hesaplar. |
| `ENROLLMENT_AUDIT` / `TRG_ENROLLMENT_AUDIT` | Ders kaydı değişikliklerini kaydeder. |
| `STUDENT_PERFORMANCE` / `COURSE_STATISTICS` | Öğrenci ve ders istatistiklerini sunar. |
| `STUDENT_COURSE_PKG` | Ortalamaları, geçme oranlarını ve kurallı not güncellemeyi sağlar. |

Örnek veride `example.invalid` adresleri kullanılır ve ekran görüntüsünde yalnızca toplanmış ders istatistikleri yer alır.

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

[Örnek verileri yükledikten sonra not sınırlarını test et](database/test-grades.sql) · 49.99 → FAILED, 50 → PASSED, NULL → NULL
