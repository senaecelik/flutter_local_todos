# Todos

![CI](https://github.com/senaecelik/flutter_local_todos/actions/workflows/flutter_ci.yml/badge.svg)

A minimal Flutter Todo app built with Cubit + Repository Pattern + Drift + get_it + Tests + CI using local persistence.

Yerel depolama kullanan, Cubit + Repository Pattern + Drift + get_it + Test + CI ile hazırlanmış sade bir Flutter Todo uygulaması.

---

## Overview / Genel Bakış

**EN:** An offline-first todo app. No internet required; all data is stored locally via SQLite. Built as a reference project to demonstrate testable architecture, clean layering, and CI integration.

**TR:** Offline çalışan, sade bir Todo uygulaması. İnternet bağlantısı gerekmez; tüm veriler cihazda SQLite ile saklanır. Test edilebilir mimari, katmanlı yapı ve CI entegrasyonunu göstermek için referans proje olarak hazırlanmıştır.

---

## Screenshots

<p float="left">
  <img src="docs/screenshots/3.png" width="30%" alt="Empty state" />
  <img src="docs/screenshots/1.png" width="30%" alt="Todo list" />
  <img src="docs/screenshots/2.png" width="30%" alt="Completed todos" />
</p>

<p align="center">
  <img src="docs/screenshots/todos.gif" width="32%" alt="Demo" />
</p>

---

## Tech Stack

| Layer / Katman | Package / Paket |
|---|---|
| State Management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) — Cubit |
| Local Database | [drift](https://pub.dev/packages/drift) + [drift_flutter](https://pub.dev/packages/drift_flutter) |
| Dependency Injection | [get_it](https://pub.dev/packages/get_it) |
| Equality | [equatable](https://pub.dev/packages/equatable) |
| Unit / Widget Testing | [bloc_test](https://pub.dev/packages/bloc_test) + [mocktail](https://pub.dev/packages/mocktail) |
| CI | GitHub Actions |

---

## Architecture / Mimari

**EN:** Based on Clean Architecture principles. Dependencies always flow inward; the `Data` layer depends on `Domain`, never the reverse.

**TR:** Clean Architecture prensiplerine dayanır. Bağımlılıklar her zaman içe doğru akar; `Data` katmanı `Domain`'e bağımlıdır, tersine değil.

```
Presentation  ──▶  Domain  ◀──  Data
  (Cubit)       (Repository Interface)   (RepositoryImpl + DataSource)
```

- **Presentation**: `TodoCubit`, `TodoState`, widgets / widget'lar
- **Domain**: `TodoRepository` (abstract interface), `Todo` entity
- **Data**: `TodoRepositoryImpl`, `TodoLocalDataSource` (Drift)

---

## Project Structure / Proje Yapısı

```
lib/
├── app/
│   └── app.dart                      # MaterialApp + BlocProvider
├── core/
│   ├── database/
│   │   └── app_database.dart         # Drift database / Drift veritabanı
│   ├── di/
│   │   └── service_locator.dart      # get_it registrations / kayıtlar
│   ├── error/
│   │   └── app_failure.dart          # Failure model / Hata modeli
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

## Features / Özellikler

- Add todo / Todo ekleme
- Complete / undo (tap row) — Tamamlama / geri alma (satıra dokun)
- Delete by swipe left / Sola kaydırarak silme
- Pending count in AppBar / AppBar'da kalan görev sayısı
- Fully offline — all data stored in SQLite / Tamamen offline — veriler SQLite'da
- Error handling via snackbar / Hata yönetimi snackbar ile

---

## Testing / Testler

**EN:** Tests cover three layers.  
**TR:** Testler üç katmanı kapsar.

| File / Dosya | Coverage / Kapsam |
|---|---|
| `todo_cubit_test.dart` | `loadTodos` success / empty / error, `addTodo` success / empty title, `deleteTodo`, `toggleTodo` |
| `todo_repository_impl_test.dart` | `getTodos`, `addTodo` success / empty title, `deleteTodo`, `toggleTodo` — including all failure cases |
| `todo_page_test.dart` | Loading, Empty, Loaded (list + pending count), Error (message + retry button) widget states |

```bash
# Run tests / Testleri çalıştır
flutter test

# With coverage / Coverage raporu ile
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

---

## CI

**EN:** Runs automatically on every `push` and `pull_request` to `main`.  
**TR:** Her `push` ve `pull_request` olayında otomatik çalışır.

```
flutter pub get  →  flutter analyze  →  flutter test --coverage
```

Workflow: [`.github/workflows/flutter_ci.yml`](.github/workflows/flutter_ci.yml)

---

## Prerequisites / Gereksinimler

- Flutter SDK ≥ 3.11
- Dart SDK ≥ 3.11

---

## Getting Started / Başlangıç

```bash
git clone https://github.com/senaecelik/flutter_local_todos.git
cd flutter_local_todos

flutter pub get
dart run build_runner build
flutter run
```
