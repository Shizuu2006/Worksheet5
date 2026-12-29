# Tahap 13 - Favorites Shared State

`FavoritesProvider` didaftarkan satu kali di app root. Daftar course, halaman detail, halaman Favorites, dan shell/badge semuanya mengakses instance yang sama.

- Daftar course memakai `context.watch` untuk status hati dan `context.read` untuk aksi toggle.
- Halaman detail menampilkan tombol berbeda untuk tambah/hapus favorite.
- Halaman Favorites menampilkan course favorit dan tampilan kosong saat tidak ada favorite.
- AppBar shell menampilkan badge jumlah favorite yang mengikuti provider secara realtime.
- Mengubah favorite pada satu screen memanggil `notifyListeners()`, sehingga seluruh screen yang mem-watch provider membangun ulang dan langsung sinkron.
