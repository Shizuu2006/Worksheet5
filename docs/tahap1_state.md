# Tahap 1 - Klasifikasi State Course Explorer

Identitas mahasiswa: `Kusuma` (`2415051054`).

Istilah **shared** di tabel mencakup state yang dipakai beberapa widget dalam satu route/shell maupun state yang memang dirancang untuk lintas screen. Shared tidak otomatis berarti global: masa hidup state tetap mengikuti pemiliknya.

| Nama state | Kategori | Pemilik | Siapa yang memakai | Alasan |
|---|---|---|---|---|
| `_index` (tab aktif) | Shared, scope shell | `_ResponsiveShellState` | `NavigationRail` atau `NavigationBar`, `IndexedStack` | Navigation controls dan konten shell harus menunjukkan tab yang sama; hanya diperlukan selama shell hidup. |
| `_showCourses` (daftar terlihat) | Local/ephemeral | `_CoursesPageState` | Header toggle dan area daftar course | Hanya mengatur tampilan daftar pada satu halaman. |
| `_showDetail` (detail pada Home) | Local/ephemeral | `_HomePageState` | Switch dan `AnimatedSwitcher` | Detail hanya dibuka/tutup di Home. |
| `_tapCount` | Local/ephemeral | `_LocalStateDemoPageState` | Teks counter dan tombol tambah | Nilai latihan sementara yang tidak dipakai screen lain. |
| `_showDetails` | Local/ephemeral | `_LocalStateDemoPageState` | Switch dan bagian detail demo | Mengatur visibilitas satu bagian pada halaman demo. |
| `_isFavorite` (lifting demo) | Shared, scope route | `_LiftingStateDemoPageState` | `CourseCard`, `_FavoriteSwitch`, teks status | Dua kontrol dan status harus membaca satu nilai yang sama; state hilang saat route demo ditutup. |
| `_favoriteCodes` | Shared, scope route | `_PropDrillingDemoPageState` | `_FavoriteSummary`, `_CourseList`, `_CourseRow` melalui constructor/callback | Ringkasan dan daftar memerlukan nilai favorite yang sama, tetapi kepemilikannya masih sebatas demo ini. |
| `favoriteCount` | Local/ephemeral | `_ValueNotifierDemoPageState` | Dua tombol dan `ValueListenableBuilder` | Counter hanya digunakan pada demo route ini; listener memperbarui tampilan jumlah. |
| `_formKey` dan validasi field | Local/ephemeral | `_FeedbackFormState` / `Form` | `TextFormField` dan `_submit()` | Validasi hanya mengatur pengiriman form ini. |
| `_nameCtrl`, `_nimCtrl`, `_commentCtrl` | Local/ephemeral | `_FeedbackFormState` | Masing-masing `TextFormField` dan `_submit()` | Teks input hanya dipakai untuk mengisi dan mengirim feedback. |
| `_loading` | Local/ephemeral | `_FeedbackFormState` | Tombol submit dan indikator loading | Hanya mewakili proses pengiriman form. |
| `_result` | Local/ephemeral | `_FeedbackFormState` | Bagian hasil pada form feedback | Hasil hanya ditampilkan setelah submit di form yang sama. |
| `_fixed` | Local/ephemeral | `_CaseState` | Switch di AppBar dan builder konten lab case aktif | Mengubah mode satu kasus eksperimen; tidak dibutuhkan screen lain. |
| `_busy` | Local/ephemeral | `_DblState` | `_open()` pada eksperimen navigasi ganda | Guard untuk menahan navigasi berulang pada widget eksperimen tersebut. |
| `favorites` (`CourseProvider`) | Shared/application, dirancang | `CourseProvider` | Tidak ada consumer aktif saat ini | API provider dapat menyimpan favorite lintas screen, tetapi pencarian kode tidak menemukan Provider wiring atau pemanggil `CourseProvider` di UI. |

## Catatan batas state

- Parameter seperti `isFavorite` pada `CourseCard`, `_FavoriteSummary`, dan `_CourseRow` adalah nilai yang diteruskan, bukan sumber state baru.
- `courses` pada `course_data.dart` adalah katalog konstan, bukan state yang berubah saat runtime.
- Identitas mahasiswa adalah konstanta konfigurasi UI, bukan state.
- Form field juga memiliki state internal Flutter; tabel mencatat controller, key, dan status yang dideklarasikan eksplisit di proyek.
- State pada folder `experiments/` dan `lab.dart` termasuk dalam inventaris proyek, walaupun beberapa hanya dapat dibuka melalui demo.
