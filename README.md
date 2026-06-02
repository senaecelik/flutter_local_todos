# Todos

Local persistence kullanan, Cubit + Repository Pattern + Drift + get_it + Test + CI ile hazırlanmış sade Flutter Todo uygulaması.

---

## Overview

Offline çalışan, sade bir Todo uygulaması. İnternet bağlantısı gerekmez; tüm veriler cihazda SQLite ile saklanır. Proje; test edilebilir mimari, katmanlı yapı ve CI entegrasyonunu göstermek için referans proje olarak hazırlanmıştır.

---

## Tech Stack

| Katman | Paket |
|---|---|
| State Management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) — Cubit |
| Local Database | [drift](https://pub.dev/packages/drift) + [drift_flutter](https://pub.dev/packages/drift_flutter) |
| Dependency Injection | [get_it](https://pub.dev/packages/get_it) |
| Equality | [equatable](https://pub.dev/packages/equatable) |
| Unit / Widget Testing | [bloc_test](https://pub.dev/packages/bloc_test) + [mocktail](https://pub.dev/packages/mocktail) |
| CI | GitHub Actions |

---

## Architecture

Clean Architecture prensipleri temel alınmıştır.

```
Presentation  ──▶  Domain  ◀──  Data
  (Cubit)          (Repository Interface)     (RepositoryImpl + DataSource)
```

- **Presentation**: `TodoCubit`, `TodoState`, widget'lar
- **Domain**: `TodoRepository` (abstract interface), `Todo` entity
- **Data**: `TodoRepositoryImpl`, `TodoLocalDataSource` (Drift)

Bağımlılıklar her zaman içe doğru akar; `Data` katmanı `Domain`'e bağımlıdır, tersine değil.

---

## Project Structure

```
lib/
├── app/
│   └── app.dart                      # MaterialApp + BlocProvider
├── core/
│   ├── database/
│   │   └── app_database.dart         # Drift veritabanı tanımı
│   ├── di/
│   │   └── service_locator.dart      # get_it kayıtları
│   ├── error/
│   │   └── app_failure.dart          # Hata modeli
│   └── result/
│       └── result.dart               # sealed Result<T>
├── feature/
│   └── todos/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── todo_local_data_source.dart
│       │   └── repositories/
│       │       └── todo_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── todo.dart
│       │   └── repositories/
│       │       └── todo_repository.dart
│       └── presentation/
│           ├── cubit/
│           │   ├── todo_cubit.dart
│           │   └── todo_state.dart
│           ├── pages/
│           │   └── todo_page.dart
│           └── widgets/
│               └── todo_list_item.dart
└── main.dart

test/
└── feature/
    └── todos/
        ├── data/repositories/
        │   └── todo_repository_impl_test.dart
        └── presentation/
            ├── cubit/
            │   └── todo_cubit_test.dart
            └── pages/
                └── todo_page_test.dart
```

---

## Features

- Todo ekleme
- Todo tamamlama / geri alma (satıra dokun)
- Todo silme (sola kaydır)
- Kalan görev sayısı (AppBar)
- Offline — tüm veriler SQLite'da saklanır
- Hata yönetimi (veritabanı hataları snackbar ile gösterilir)

---

## Testing

Testler üç katmanı kapsar:

| Dosya | Kapsam |
|---|---|
| `todo_cubit_test.dart` | `loadTodos` success / empty / error, `addTodo` success / empty title, `deleteTodo`, `toggleTodo` |
| `todo_repository_impl_test.dart` | `getTodos`, `addTodo` success / empty title, `deleteTodo`, `toggleTodo` — tüm başarısız durumlar dahil |
| `todo_page_test.dart` | Loading, Empty, Loaded (liste + pending count), Error (mesaj + retry butonu) widget state'leri |

Testleri çalıştırmak için:

```bash
flutter test
```

Coverage raporu ile:

```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

---

## CI

GitHub Actions ile her `push` ve `pull_request` olayında otomatik çalışır:

```
flutter pub get  →  flutter analyze  →  flutter test --coverage
```

Workflow dosyası: `.github/workflows/flutter_ci.yml`

Badge eklemek için `README.md`'ye şunu ekle (kendi repo bilgilerinle):

```markdown
![CI](https://github.com/<owner>/<repo>/actions/workflows/flutter_ci.yml/badge.svg)
```

---

## Screenshots

> Ekran görüntülerini `screenshots/` klasörüne ekleyip aşağıdaki bölümü doldurun.

| Boş Liste | Todo Listesi | Hata Durumu |
|---|---|---|
| _(ekle)_ | _(ekle)_ | _(ekle)_ |

---

## Getting Started

```bash
git clone <repo-url>
cd flutter_testing_ci_starter

flutter pub get
dart run build_runner build
flutter run
```
