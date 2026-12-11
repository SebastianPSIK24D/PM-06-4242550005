import 'package:flutter/material.dart';

import 'data.dart';

/// Halaman daftar destinasi.
class HalamanDaftar extends StatelessWidget {
  const HalamanDaftar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Sumatera Utara')),
      body: ListView.builder(
        itemCount: daftarDestinasi.length,
        itemBuilder: (context, i) {
          final Destinasi d = daftarDestinasi[i];
          return ListTile(
            leading: Icon(d.ikon),
            title: Text(d.nama),
            subtitle: Text(d.lokasi),
            trailing: Text(d.tiketTeks),
          );
        },
      ),
    );
  }
}
