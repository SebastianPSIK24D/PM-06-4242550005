# Jelajah Sumut - Aplikasi Wisata Sumatera Utara

Tugas Rutin 6 - Pemrograman Mobile (3KOM40215)

## Identitas
- **Nama:** Sebastian Saut Marulitua Sinaga
- **NIM:** 4242550005
- **Kelas:** PSIK 24D

## Deskripsi
Aplikasi panduan wisata Sumatera Utara dengan tampilan responsif untuk
ponsel dan tablet: daftar destinasi berupa grid, halaman detail, dan halaman
tentang. Harga tiket pada data hanyalah contoh.

## Rute
| Alamat | Halaman |
|---|---|
| `/` | Daftar destinasi (grid) |
| `/destinasi/:id` | Detail destinasi, ID tidak dikenal menampilkan "tidak ditemukan" |
| `/tentang` | Tentang aplikasi |

## Tangkapan Layar
| Ponsel | Tablet |
|---|---|
| ![Daftar ponsel](screenshots/daftar_ponsel.png) | ![Daftar tablet](screenshots/daftar_tablet.png) |
| ![Detail ponsel](screenshots/detail_ponsel.png) | ![Detail tablet](screenshots/detail_tablet.png) |

## Penjelasan Keputusan Responsif

Saya memakai tiga batas lebar. Pertama, 840 dp untuk kerangka navigasi: di
bawahnya `NavigationBar` di bawah layar, mulai 840 dp `NavigationRail` di
samping, sesuai kelas ukuran jendela expanded pada Material 3. Di sini saya
memakai `MediaQuery.sizeOf` karena yang ditentukan adalah ukuran seluruh
jendela aplikasi.

Kedua, jumlah kolom grid ditentukan `LayoutBuilder` dengan batas 600 dp (2
kolom) dan 900 dp (3 kolom, di atasnya 4 kolom). Saya memilih `LayoutBuilder`
karena yang penting adalah lebar area konten yang tersisa. Pada layar lebar,
`NavigationRail` memakan sebagian lebar, sehingga `MediaQuery` akan
menghitung kolom terlalu banyak.

Ketiga, halaman detail berpindah ke susunan berdampingan (`Row`) pada lebar
konten 700 dp ke atas dan vertikal (`Column`) di bawahnya, juga memakai
`LayoutBuilder`. Kartu memakai tinggi tetap dengan gambar di dalam `Expanded`,
dan teks dibatasi `maxLines` dengan ellipsis supaya tidak overflow dari 360
sampai 1280 dp. Label kategori di atas gambar memakai `Stack`.

## Pernyataan Penggunaan AI

Saya menggunakan AI sebagai asisten belajar untuk membaca
spesifikasi tugas, menyusun kerangka kode, dan memahami LayoutBuilder,
MediaQuery, dan go_router. Aplikasi saya jalankan sendiri, saya uji dengan
mengubah ukuran jendela dari sekitar 360 sampai 1280 dp, lalu saya periksa
dengan `flutter analyze`. Penjelasan di README ini saya tulis berdasarkan
pemahaman saya terhadap kode tersebut.