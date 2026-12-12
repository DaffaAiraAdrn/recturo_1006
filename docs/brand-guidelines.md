# Pedoman Merek dan Desain Recturo

Sumber acuan tunggal untuk warna, huruf, bentuk, ikon, gerak, dan gaya bahasa di aplikasi Recturo. Semua nilai di sini diterapkan di `lib/theme/app_theme.dart`; widget tidak boleh menulis warna atau ukuran huruf sendiri bila sudah ada di tema.

## 1. Identitas

| Atribut | Nilai |
|---|---|
| Nama | Recturo |
| Label di HP | Recturo 1006 |
| Kalimat singkat | Bacaan harian untuk developer. |
| Kepribadian | Tenang, fokus, rapi, ramah bagi pemula |
| Pengguna | Mahasiswa dan pengembang pemula yang membaca artikel teknologi |

## 2. Warna

### 2.1 Mode terang

| Peran | Hex | Pemakaian |
|---|---|---|
| Primer (*Ink Purple*) | `#2E1053` | AppBar, tombol utama, header Login |
| Aksen (*Violet*) | `#6D28D9` | Chip terpilih, ikon aktif, tautan, centang selesai |
| Latar | `#F7F7FA` | `scaffoldBackgroundColor` |
| Permukaan | `#FFFFFF` | Kartu, panel Login, *bottom sheet* |
| Garis | `#E6E3EE` | Tepi kartu, pemisah, tepi isian |
| Teks utama | `#1C1A22` | Judul dan isi |
| Teks sekunder | `#6B6780` | Penulis, tanggal, keterangan |
| Galat | `#D14343` | Pesan galat, latar geser hapus |

### 2.2 Mode gelap

| Peran | Hex |
|---|---|
| Primer | `#C4B5FD` (ungu terang agar terbaca di latar gelap) |
| AppBar | `#2E1053` (tetap, identitas merek) |
| Latar | `#121016` |
| Permukaan | `#1C1A22` |
| Garis | `#2E2A38` |
| Teks utama | `#EDEBF2` |
| Teks sekunder | `#A9A4B8` |
| Galat | `#F08080` |

### 2.3 Aturan

- Kontras teks minimal 4,5 : 1 (WCAG AA). Putih di atas `#2E1053` dan `#1C1A22` di atas `#FFFFFF` memenuhi syarat.
- Aksen `#6D28D9` hanya untuk penanda (chip, ikon, tautan), tidak untuk blok besar.
- Warna komponen (kartu, tombol, isian, chip, navigasi, pemisah, SnackBar) diatur terpusat di tema. Beberapa warna abu-abu dan merah untuk teks sekunder, kotak pengganti gambar, dan ikon galat masih ditulis langsung di widget (`Colors.grey`, `Colors.red`).
- Gradasi hanya dipakai pada lapisan gelap di atas gambar carousel.

## 3. Huruf

Huruf: **Plus Jakarta Sans** (SIL Open Font License), disertakan sebagai *asset* agar tetap tampil tanpa internet. Huruf ini dirancang oleh Tokotype (Indonesia) untuk identitas kota Jakarta.

| Peran (TextTheme) | Ukuran | Ketebalan | Pemakaian |
|---|---|---|---|
| `headlineSmall` | 22 | Bold 700 | Judul di Detail, judul Login |
| `titleLarge` | 20 | SemiBold 600 | Judul AppBar |
| `titleMedium` | 16 | SemiBold 600 | Judul kartu, judul bagian |
| `bodyLarge` | 15 | Regular 400, tinggi baris 1,5 | Deskripsi artikel |
| `bodyMedium` | 14 | Regular 400 | Isi umum |
| `labelLarge` | 14 | SemiBold 600 | Teks tombol |
| `bodySmall` | 12 | Medium 500 | Penulis, tanggal, tag |

## 4. Bentuk dan jarak

| Elemen | Nilai |
|---|---|
| Sudut kartu | 16 |
| Sudut tombol dan isian | 12 |
| Chip | Kapsul (*stadium*) |
| Kartu | Datar (*elevation* 0) dengan tepi 1 px warna Garis |
| Tinggi tombol | 52 |
| Jarak tepi layar | 16 |
| Jarak antar-kartu | 12 |
| Satuan jarak | Kelipatan 4 (4, 8, 12, 16, 24) |

## 5. Ikon dan gambar

- Ikon Material versi *outlined*; versi terisi hanya untuk keadaan aktif (tab terpilih, artikel tersimpan, selesai dibaca).
- Ukuran ikon 20–24; ikon keadaan kosong atau galat 64.
- Gambar artikel selalu dipotong sudutnya (`ClipRRect`) dan memiliki kotak pengganti bila gagal dimuat.

## 6. Gerak

- Durasi 200–300 ms dengan kurva `Curves.easeOutCubic`.
- Animasi dipakai untuk memberi makna (perpindahan halaman, perubahan status), bukan hiasan.

## 7. Gaya bahasa

- Bahasa Indonesia baku yang ramah, kalimat pendek, menyapa dengan "Anda" bila perlu.
- Tombol diawali kata kerja: "Masuk", "Daftar", "Simpan ke Bacaan", "Buka artikel", "Coba lagi".
- Pesan galat menyebut masalah lalu jalan keluarnya, contoh: "Kata sandi salah. Periksa lalu coba lagi."
- Hindari istilah teknis di layar (bukan "Error 404", melainkan "Artikel tidak ditemukan").
