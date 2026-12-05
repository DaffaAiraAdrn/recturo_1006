# Kebutuhan Aplikasi Recturo

Status: draf, 5 Desember 2026. Periksa dan sesuaikan sebelum menulis kode fitur.

## 1. Identitas

| Atribut | Nilai |
|---|---|
| Nama aplikasi | Recturo |
| Nama proyek | `recturo_1006` |
| `applicationId` | `dev.appmob.daffa.recturo_1006` |
| Label di HP | `Recturo 1006` |
| Repositori | https://github.com/DaffaAiraAdrn/recturo_1006 |

## 2. Masalah dan target pengguna

- **Masalah:** mahasiswa informatika dan pengembang pemula sering menemukan artikel pemrograman yang bermanfaat, tetapi tidak sempat langsung membacanya dan mudah lupa poin pentingnya.
- **Solusi:** Recturo menampilkan artikel teknologi dari DEV.to per topik. Pengguna dapat menyimpan artikel ke daftar bacaan di perangkat, menandai artikel yang sudah selesai dibaca, dan menulis catatan belajar.
- **Target pengguna:** mahasiswa informatika, pengembang pemula, dan pembelajar mandiri.

## 3. Sumber data

- API: DEV.to (Forem) API, `https://dev.to/api`, tanpa API key.
- *Header*: `User-Agent: RecturoApp/1.0` dan `Accept: application/vnd.forem.api-v1+json`.

| Tujuan | *Endpoint* | Keterangan |
|---|---|---|
| Daftar artikel | `GET /articles?tag={topik}&per_page=20&page=1` | Respons berupa *list* JSON |
| Detail artikel | `GET /articles/{id}` | Tambahan `body_html` dan `body_markdown` |

Contoh respons: `docs/contoh_respons_daftar.json` dan `docs/contoh_respons_detail.json`.

Field yang dipakai (model `Article`):

| Field JSON | Properti Dart | Tipe | Nilai bawaan / catatan |
|---|---|---|---|
| `id` | `id` | `int` | wajib |
| `title` | `title` | `String` | `'Tanpa judul'` |
| `description` | `description` | `String` | `''` |
| `cover_image` → `social_image` | `imageUrl` | `String` | `''`, `cover_image` sering `null` |
| `url` | `url` | `String` | untuk membuka artikel asli |
| `published_at` | `publishedAt` | `DateTime` | ISO 8601 |
| `reading_time_minutes` | `readingTime` | `int` | `1` |
| `positive_reactions_count` | `reactions` | `int` | `0` |
| `comments_count` | `comments` | `int` | `0` |
| `tag_list` / `tags` | `tags` | `List<String>` | bisa *list* atau *string* "a, b" tergantung *endpoint* |
| `user.name` | `authorName` | `String` | `'Anonim'` |
| `user.profile_image` | `authorAvatar` | `String` | `''` |

## 4. Daftar halaman (W1)

| Halaman | Tujuan | Komponen utama | Data lewat *constructor* | Aksi pengguna |
|---|---|---|---|---|
| Login | Masuk dengan email dan kata sandi | 2 `TextFormField`, tombol masuk, tautan daftar | — | Masuk, ke Registrasi |
| Registrasi | Membuat akun | 3 `TextFormField` (email, kata sandi, ulang) | — | Daftar, kembali ke Login |
| Beranda (daftar artikel) | Menjelajah artikel per topik | Chip topik, `ListView.builder` kartu artikel, 4 keadaan | — | Pilih topik, tarik untuk muat ulang, ketuk kartu |
| Detail artikel | Membaca ringkasan dan menyimpan | Gambar `Hero`, judul, penulis, tag, deskripsi, tombol simpan | `Article article` | Simpan/hapus dari daftar bacaan, buka artikel asli |
| Daftar bacaan (koleksi) | Melihat artikel tersimpan | `ListView` dari SQLite, `Dismissible` | — | Geser untuk hapus, ketuk ke detail, tandai selesai |
| Profil dan pengaturan | Akun dan preferensi | Email pengguna, *switch* tema gelap, topik bawaan, tombol keluar | — | Ubah tema, ubah topik bawaan, keluar |

Navigasi: Login ↔ Registrasi. Setelah masuk, Beranda, Daftar bacaan, dan Profil berada dalam `NavigationBar`. Beranda dan Daftar bacaan menuju Detail.

## 5. Kebutuhan fungsional

| Kode | Pengguna dapat ... | Fitur |
|---|---|---|
| F1 | mendaftar, masuk, dan keluar dengan email dan kata sandi | W7 |
| F2 | melihat daftar artikel per topik dari DEV.to | W2, W4 |
| F3 | melihat keadaan *loading*, kosong, dan *error* dengan tombol coba lagi | W4 |
| F4 | memuat ulang daftar dengan menarik layar ke bawah | W6 |
| F5 | membuka detail artikel dengan animasi `Hero` pada gambar | W1, W6 |
| F6 | menyimpan dan menghapus artikel dari daftar bacaan | W3, W5 |
| F7 | menghapus artikel tersimpan dengan menggeser kartu | W6 |
| F8 | menandai artikel tersimpan sebagai selesai dibaca dan menulis catatan | W5 |
| F9 | mengubah tema gelap/terang dan topik bawaan yang tetap tersimpan setelah aplikasi ditutup | W5 |
| F10 | memasang APK *release* bernama Recturo 1006 di HP | W9, W10 |

## 6. State bersama (W3)

| `ChangeNotifier` | State | Dipakai di |
|---|---|---|
| `ArticleProvider` | daftar artikel, topik aktif, status (`loading`, `data`, `empty`, `error`), pesan *error* | Beranda |
| `ReadingListProvider` | daftar artikel tersimpan, `isSaved(id)` | Beranda, Detail, Daftar bacaan |
| `SettingsProvider` | tema gelap, topik bawaan | Profil, `MaterialApp` |

## 7. Data lokal (W5)

Tabel SQLite `saved_articles` (versi 1), kunci utama gabungan `(id, uid)` agar data tiap akun terpisah:

| Kolom | Tipe | Keterangan |
|---|---|---|
| `id` | INTEGER | ID artikel DEV.to |
| `uid` | TEXT | UID Firebase pemilik |
| `title` | TEXT | |
| `image_url` | TEXT | |
| `author_name` | TEXT | |
| `url` | TEXT | |
| `note` | TEXT | catatan belajar, boleh kosong |
| `is_done` | INTEGER | 0 atau 1 |
| `saved_at` | TEXT | ISO 8601 |

Key `shared_preferences`: `is_dark_mode` (bool), `default_tag` (String, bawaan `flutter`).

## 8. Animasi dan *gesture* (W6)

- `Hero` pada gambar sampul dari kartu ke Detail, `tag: 'article-${id}'`.
- Animasi tambahan: `AnimatedSwitcher` pada ikon tombol simpan.
- *Gesture* selain ketuk: `RefreshIndicator` di Beranda dan `Dismissible` dengan *undo* di Daftar bacaan.

## 9. Kebutuhan nonfungsional

- Permintaan HTTP diberi `timeout` 10 detik dan pemeriksaan `statusCode`.
- Pesan *error* ditulis dalam bahasa Indonesia, termasuk pesan dari Firebase Auth.
- Gambar memakai `loadingBuilder` dan `errorBuilder`. Teks panjang dipotong dengan `TextOverflow.ellipsis`.
- Tema konsisten dari satu `ThemeData` (Material 3). `IconButton` diberi `tooltip`.
- `flutter analyze` tanpa *error*, minimal 3 test lulus.

## 10. Batasan dan bonus

- Tidak ada fitur menulis atau mengomentari artikel di DEV.to (API dipakai hanya untuk membaca).
- Isi lengkap artikel dibuka di peramban melalui `url`, bukan ditampilkan penuh di aplikasi.
- Bonus (hanya bila semua fitur wajib selesai): paginasi saat menggulir ke bawah.
