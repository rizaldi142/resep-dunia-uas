# Resep Dunia

Aplikasi mobile Flutter untuk menjelajahi resep masakan dari seluruh dunia.
Proyek ini merupakan pengembangan aplikasi UTS untuk Tugas UAS Pemrograman Mobile.

## Deskripsi Singkat
Resep Dunia mengambil data resep dari API publik [TheMealDB](https://www.themealdb.com/api.php).
Pengguna dapat mencari resep, menelusuri berdasarkan kategori atau negara asal, lalu melihat
bahan-bahan dan langkah memasak.

## Fitur Utama (UTS)
- Pencarian resep berdasarkan nama (halaman utama).
- Tampilan hasil dalam bentuk grid berisi foto, nama, kategori, dan negara asal.
- Penanganan kondisi loading, success, dan error dengan tombol "Coba lagi".

## Fitur / Halaman Baru (UAS)
| Halaman | Akses | Fungsi |
|---|---|---|
| Kategori Resep (`category_page.dart`) | Ikon kategori di AppBar halaman utama | Menampilkan daftar kategori (Beef, Chicken, Dessert, dst.) |
| Masakan per Negara (`area_page.dart`) | Ikon globe di AppBar halaman utama | Menampilkan daftar negara asal masakan beserta bendera |
| Daftar Resep (`meal_list_page.dart`) | Pilih kategori atau negara | Menampilkan resep sesuai kategori/negara yang dipilih (halaman dipakai ulang) |
| Detail Resep (`meal_detail_page.dart`) | Ketuk kartu resep | Menampilkan foto, bahan-bahan, dan cara membuat |

Navigasi menggunakan `Navigator.push` dengan `MaterialPageRoute`. Seluruh halaman baru mengambil data
dari API menggunakan `http`, dikonversi menjadi model Dart, dan ditampilkan dengan `FutureBuilder`
(loading, success, error).

## Struktur Folder
```
lib/
├── main.dart
├── models/      meal.dart, meal_category.dart, meal_detail.dart
├── services/    meal_service.dart        (semua request ke API)
├── pages/       home_page, category_page, area_page, meal_list_page, meal_detail_page
└── widgets/     meal_card.dart, error_view.dart
test/            widget_test.dart
```

## Teknologi dan Package
- Flutter dan Dart
- [`http`](https://pub.dev/packages/http) untuk permintaan HTTP ke API
- Material 3
- Sumber data: TheMealDB API (`https://www.themealdb.com/api/json/v1/1/`)

## Langkah Menjalankan
1. Pasang [Flutter SDK](https://docs.flutter.dev/get-started/install) dan pastikan `flutter doctor` berhasil.
2. Clone repositori ini lalu masuk ke foldernya.
3. Jalankan `flutter pub get`.
4. Sambungkan perangkat/emulator, lalu jalankan `flutter run`.
5. (Opsional) Jalankan pengujian dengan `flutter test`.

Aplikasi membutuhkan koneksi internet.
