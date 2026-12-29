# course_explorer

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Struktur Folder & Tanggung Jawab

| Folder | Tanggung jawab singkat |
|---|---|
| `lib/models/` | Mendefinisikan model data/domain (`Course`) dan mapping dari JSON ke objek Dart. |
| `lib/services/` | Memuat data mentah dari sumber eksternal/aset lokal (`rootBundle` + decode JSON) tanpa bergantung pada UI. |
| `lib/repositories/` | Menjembatani service ke layer aplikasi dengan mengubah data mentah menjadi model yang siap dipakai provider/UI. |
| `lib/providers/` | Mengelola state aplikasi (`ChangeNotifier`) seperti status loading/error/success, data course, dan favorites, lalu memberi notifikasi ke UI. |
| `lib/screens/` | Menyusun halaman/layar aplikasi dan alur navigasi (Home, Courses, Detail, Favorites, Profile, shell responsif, lab). |
| `lib/widgets/` | Komponen UI reusable/presentational (mis. `CourseCard`, `IdentityBanner`, form feedback) yang dipakai oleh screen. |
| `lib/experiments/` | Halaman/demo eksperimen pembelajaran state (local/lifting/prop drilling/ValueNotifier/ChangeNotifier) yang terpisah dari fitur utama. |
| `assets/` | Menyimpan aset statis aplikasi, termasuk data sumber course (`assets/data/courses.json`). |

**Ringkasan alur data:** UI (`screens/widgets`) -> `Provider` -> `Repository` -> `Service` -> `assets` (`rootBundle`/JSON).
