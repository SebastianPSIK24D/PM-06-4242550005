import 'package:flutter/material.dart';

import 'data.dart';
import 'ukuran_layar.dart';
import 'widgets/kartu_destinasi.dart';

/// Halaman daftar destinasi berupa grid yang kolomnya menyesuaikan lebar.
class HalamanDaftar extends StatelessWidget {
  const HalamanDaftar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Sumatera Utara')),
      // LayoutBuilder: yang diukur adalah lebar area konten yang tersisa
      // (setelah dikurangi NavigationRail di layar lebar).
      body: LayoutBuilder(
        builder: (context, batas) {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: jumlahKolom(batas.maxWidth),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: tinggiKartu,
            ),
            itemCount: daftarDestinasi.length,
            itemBuilder: (context, i) =>
                KartuDestinasi(destinasi: daftarDestinasi[i]),
          );
        },
      ),
    );
  }
}
