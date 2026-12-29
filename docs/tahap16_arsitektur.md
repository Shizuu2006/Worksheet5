# Tahap 16 - Audit Arah Dependensi

## Diagram dependency

```text
models/
  ^ shared by
  |
widgets/  ----> providers/ ----> repositories/ ----> services/
screens/  ----/       |                |
                      |                +----> models/
                      +----> models/

main.dart
  | composition root
  +----> providers/, repositories/, services/, screens/
```

Arah implementasi utama:

```text
screens/widgets -> providers -> repositories -> services
                         |
                         +-> models

models dipakai bersama oleh widgets, providers, dan repositories.
```

## Tanggung jawab tiap lapisan

- `models/`: bentuk data typed dan factory parsing tanpa akses data/UI.
- `widgets/`: komponen presentasi reusable; menerima data/aksi atau mengakses provider.
- `screens/`: layout layar, navigasi, status UI, dan panggilan aksi provider.
- `providers/`: state aplikasi, `notifyListeners()`, operasi UI-facing, dan orkestrasi repository.
- `repositories/`: abstraksi sumber data dan konversi raw JSON menjadi model typed.
- `services/`: akses data teknis, khususnya `rootBundle` dan decode JSON asset.
- `main.dart`: composition root yang membangun repository, provider, dan dependency tree.

## Hasil audit

Tidak ditemukan import screen/widget ke repository atau service. Tidak ditemukan repository/provider/service yang kembali ke screen/widget.

- Screen/provider menggunakan `Course` dari `models/` sesuai kebutuhan.
- `CourseProvider` hanya bergantung pada `CourseRepository` dan model.
- `CourseRepository` hanya bergantung pada `CourseService` dan model.
- `CourseService` hanya bergantung pada Flutter services dan JSON decoder.
- `main.dart` memuat wiring provider/repository/service, yang merupakan tempat yang tepat sebagai composition root.

Models memang boleh dipakai lintas lapisan. Ketergantungan tidak boleh naik kembali ke lapisan UI atau membalik arah dependency.
