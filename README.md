# Course Explorer v2

**Nama:** Kusuma

**NIM:** 2415051054

## Deskripsi

Course Explorer v2 adalah aplikasi Flutter responsif untuk menampilkan daftar course, membuka detail course, menyimpan favorite lintas screen, dan menampilkan status pemuatan data. Aplikasi menerapkan state management, pemisahan model/data/business logic/UI, serta pola local/shared state.

## Fitur

- Navigasi responsif dengan NavigationRail dan NavigationBar.
- Daftar course dengan layout grid responsif.
- Halaman detail course.
- Favorite bersama lintas daftar, detail, dan halaman Favorites.
- Badge jumlah favorite.
- Tampilan awal kosong saat belum ada favorite.
- Status asynchronous: initial, loading, success, dan error.
- Tombol simulasi loading/error serta tombol Coba Lagi.
- Identitas mahasiswa pada AppBar dan banner UI.
- Eksperimen state management untuk pembelajaran Tahap 1-7.

## Struktur Folder

```text
lib/
├── main.dart
├── course_data.dart
├── models/
│   └── course.dart
├── services/
│   └── course_service.dart
├── repositories/
│   └── course_repository.dart
├── providers/
│   └── course_provider.dart
├── screens/
│   ├── responsive_shell.dart
│   ├── home_page.dart
│   ├── courses_page.dart
│   ├── course_detail_page.dart
│   ├── favorites_page.dart
│   ├── profile_page.dart
│   └── lab.dart
├── widgets/
│   ├── course_card.dart
│   ├── feedback_form.dart
│   └── identity.dart
└── experiments/

assets/
└── data/
    └── courses.json
```

Arah dependency: `screens/widgets -> providers -> repositories -> services`. Model `Course` dipakai bersama oleh lapisan yang membutuhkan data course.

## Cara Menjalankan

Pastikan Flutter SDK dan dependency sudah tersedia:

```powershell
flutter pub get
flutter run -d windows
```

Untuk perangkat lain:

```powershell
flutter devices
flutter run -d <device-id>
```

## Verifikasi

```powershell
flutter analyze
flutter test
flutter build windows
```

## Daftar Tahap Praktikum

1. Tahap 0 - Review project dan environment.
2. Tahap 1 - Identifikasi local dan shared state.
3. Tahap 2 - Eksperimen prop drilling dengan `setState()`.
4. Tahap 3 - Lifting state up dan single source of truth.
5. Tahap 4 - State sederhana dengan `ValueNotifier`.
6. Tahap 5 - `ChangeNotifier` dan `ListenableBuilder`.
7. Tahap 6 - Integrasi package `provider` melalui `MultiProvider`.
8. Tahap 7 - Penggunaan `context.watch()` dan `context.read()`.
9. Tahap 8 - Model `Course` dan `Course.fromJson`.
10. Tahap 9 - `CourseService` membaca JSON asset.
11. Tahap 10 - `CourseRepository` dan dependency injection.
12. Tahap 11 - Async state initial/loading/success/error.
13. Tahap 12 - Refactor struktur `lib/`.
14. Tahap 13 - Favorite shared lintas screen.
15. Tahap 14 - Integrasi Course Explorer v2.
16. Tahap 15 - Debugging lifecycle dan state.
17. Tahap 16 - Audit arah dependency architecture.
18. Tahap 17 - Dokumentasi final README.
