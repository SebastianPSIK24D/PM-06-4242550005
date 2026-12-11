// Model dan data destinasi wisata Sumatera Utara

import 'package:flutter/material.dart';

/// Memformat bilangan bulat menjadi rupiah, contoh: 25000 -> "Rp25.000".
extension RupiahInt on int {
  String get rupiah {
    final RegExp pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}

/// Satu destinasi wisata.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
    this.gambar,
  });

  final int id;
  final String nama;
  final String lokasi;
  final String kategori;
  final String deskripsi;
  final String? gambar;

  /// Harga tiket dalam rupiah; 0 berarti gratis.
  final int hargaTiket;
  final IconData ikon;
  final Color warna;

  /// Teks harga siap tampil.
  String get tiketTeks => hargaTiket == 0 ? 'Gratis' : hargaTiket.rupiah;
}

const List<Destinasi> daftarDestinasi = [
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    lokasi: 'Kab. Samosir',
    kategori: 'Danau',
    deskripsi:
        'Danau vulkanik yang sangat luas dengan Pulau Samosir di '
        'tengahnya. Cocok untuk menikmati pemandangan, kuliner, dan budaya '
        'Batak.',
    hargaTiket: 0,
    ikon: Icons.water,
    warna: Color(0xFF0277BD),
    gambar: 'assets/images/danau_toba.jpg',
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    lokasi: 'Kab. Langkat',
    kategori: 'Alam',
    deskripsi:
        'Pintu masuk kawasan Taman Nasional Gunung Leuser yang '
        'terkenal untuk wisata melihat orangutan sumatera di hutan hujan.',
    hargaTiket: 100000,
    ikon: Icons.park,
    warna: Color(0xFF2E7D32),
    gambar: 'assets/images/bukit_lawang.jpg',
  ),
  Destinasi(
    id: 3,
    nama: 'Bukit Gundaling',
    lokasi: 'Berastagi, Kab. Karo',
    kategori: 'Pegunungan',
    deskripsi:
        'Titik pandang berhawa sejuk di dataran tinggi Karo dengan '
        'latar Gunung Sibayak dan Gunung Sinabung.',
    hargaTiket: 10000,
    ikon: Icons.terrain,
    warna: Color(0xFF558B2F),
    gambar: 'assets/images/bukit_gundaling.jpg',
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Peninggalan Kesultanan Deli di jantung Kota Medan dengan '
        'arsitektur perpaduan Melayu, Timur Tengah, dan Eropa.',
    hargaTiket: 10000,
    ikon: Icons.account_balance,
    warna: Color(0xFFB26A00),
    gambar: 'assets/images/istana_maimun.jpg',
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    lokasi: 'Kab. Karo',
    kategori: 'Air Terjun',
    deskripsi:
        'Air terjun tinggi di Kabupaten Karo yang jatuh ke arah '
        'Danau Toba, dengan titik pandang di tepi tebing.',
    hargaTiket: 10000,
    ikon: Icons.water_drop,
    warna: Color(0xFF00838F),
    gambar: 'assets/images/sipiso_piso.jpg',
  ),
  Destinasi(
    id: 6,
    nama: 'Pantai Cermin',
    lokasi: 'Kab. Serdang Bedagai',
    kategori: 'Pantai',
    deskripsi:
        'Pantai yang relatif dekat dari Medan, populer untuk '
        'bersantai di akhir pekan dan menikmati kuliner pesisir.',
    hargaTiket: 15000,
    ikon: Icons.beach_access,
    warna: Color(0xFF5E35B1),
    gambar: 'assets/images/pantai_cermin.jpg',
  ),
  Destinasi(
    id: 7,
    nama: 'Masjid Raya Al-Mashun',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Masjid bersejarah di Kota Medan dengan kubah dan ornamen '
        'khas, tidak jauh dari Istana Maimun.',
    hargaTiket: 0,
    ikon: Icons.mosque,
    warna: Color(0xFF6D4C41),
    gambar: 'assets/images/masjid_al_mashun.jpg',
  ),
];

/// Mencari destinasi berdasarkan [id]; null jika tidak ada.
Destinasi? cariDestinasi(int id) {
  return daftarDestinasi.where((d) => d.id == id).firstOrNull;
}
