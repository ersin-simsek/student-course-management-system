[English](README.md) | [Türkçe](README.tr.md) | [Deutsch](README.de.md)

# Student Course Management System

## Projenin çıkış noktası

Bu projeyi Polonya'daki Rzeszów University of Technology bünyesinde gerçekleştirdiğim Erasmus+ eğitimim sırasında veri tabanı dersi kapsamında geliştirdim.

Uygulama, öğrenci bilgilerinin, ders kayıtlarının ve akademik sonuçların tek bir sistem üzerinden yönetilmesini sağlıyor. İlişkisel veri tabanı tasarımı, veri yönetimi ve raporlama özelliklerini Oracle APEX uygulamasında bir araya getiriyor.

Veri katmanı Oracle Database, SQL ve PL/SQL kullanır. Arayüz Oracle APEX 26.1.0 ve Universal Theme üzerine kuruludur.

## Özellikler

- Oracle APEX hesabıyla giriş yapın. Öğrenci ve ders kayıtlarını oluşturun, görüntüleyin, düzenleyin ve silin. Ders kayıtlarını ve notları yönetin.
- Birleştirilmiş sonuçları arama, sıralama ve dışa aktarma özellikli etkileşimli raporlarla inceleyin. Gösterge panelinde toplamlar, ders kayıtları, geçme durumları ve en yüksek notlar yer alır.

## Ekran görüntüleri

![Yönetim paneli](screenshots/dashboard.png)

![Öğrenci sonuçları](screenshots/student-results.png)

[Öğrenci performansı görünümü](screenshots/student-performance.png)

[Ders istatistikleri](screenshots/course-statistics.png)

[Ders kaydı değişiklik günlüğü](screenshots/enrollment-audit.png)

[Veri tabanı yükseltme kontrolü](screenshots/upgrade-results.png)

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

Öğrenci e-posta adresleri ve öğrenci/ders çiftleri benzersizdir. AKTS değerleri 1–30, notlar 0–100 aralığındadır. 50 ve üzeri not geçer. Öğrenci veya ders silindiğinde ilgili ders kayıtları da silinir.

[Örnek sorgular](database/useful-queries.sql)

## Kurulum

1. Oracle APEX çalışma alanında **SQL Workshop → SQL Scripts** bölümünü açın. Önce şemayı, ardından örnek veriyi çalıştırın.
   - [`database/schema.sql`](database/schema.sql)
   - [`database/sample-data.sql`](database/sample-data.sql)
2. **App Builder → Import** bölümünde SQL dışa aktarım dosyasını yükleyin, sihirbazı izleyerek uygulamayı kurun ve çalıştırın. Dosya, APEX 26.1.0 üzerinde 207335 numaralı uygulamadan alındı. Yeni çalışma alanında uygulama kimliği farklı olabilir. [`apex/application-export.sql`](apex/application-export.sql)

## İsteğe bağlı veri tabanı yükseltmesi

Mevcut bir kurulumda yükseltme betiğini **SQL Workshop → SQL Scripts** bölümünden çalıştırın. Betik mevcut öğrenci, ders ve ders kayıtlarını koruyarak değişiklik günlüğü, analitik görünümler ve bir PL/SQL paketi ekler. Yeni nesneleri betikteki doğrulama sorgularıyla kontrol edin. [`database/upgrade.sql`](database/upgrade.sql)

| Veri tabanı nesnesi | İşlev |
| --- | --- |
| `TRG_ENROLLMENT_STATUS` / `TRG_SET_ENROLLMENT_STATUS` | Not üzerinden sonucu hesaplar. |
| `ENROLLMENT_AUDIT` / `TRG_ENROLLMENT_AUDIT` | Ders kaydı değişikliklerini kaydeder. |
| `STUDENT_PERFORMANCE` / `COURSE_STATISTICS` | Öğrenci ve ders istatistiklerini sunar. |
| `STUDENT_COURSE_PKG` | Ortalamaları, geçme oranlarını ve kurallı not güncellemeyi sağlar. |
