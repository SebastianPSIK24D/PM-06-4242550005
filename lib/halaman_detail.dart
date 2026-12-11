import 'package:flutter/material.dart';

import 'data.dart';
import 'halaman_tidak_ditemukan.dart';
import 'ukuran_layar.dart';
import 'widgets/panel_destinasi.dart';

/// Detail destinasi vertikal di layar sempit, berdampingan di layar lebar
class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  /// Null jika ID pada alamat tidak dikenal
  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    // Salinan lokal agar tipenya otomatis non-null setelah dicek
    final Destinasi? d = destinasi;
    if (d == null) {
      return const HalamanTidakDitemukan(pesan: 'Destinasi tidak ditemukan.');
    }

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      // LayoutBuilder, susunan ditentukan lebar area konten yang tersedia
      body: LayoutBuilder(
        builder: (context, batas) {
          final bool lebar = batas.maxWidth >= batasDetailLebar;

          final Widget gambar = ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: lebar ? 360 : 220,
              width: double.infinity,
              child: PanelDestinasi(destinasi: d, ukuranIkon: 96),
            ),
          );
          final Widget info = _InfoDestinasi(destinasi: d);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: lebar
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: gambar),
                      const SizedBox(width: 24),
                      Expanded(flex: 3, child: info),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [gambar, const SizedBox(height: 16), info],
                  ),
          );
        },
      ),
    );
  }
}

/// Nama, lokasi, tiket, dan deskripsi destinasi
class _InfoDestinasi extends StatelessWidget {
  const _InfoDestinasi({required this.destinasi});

  final Destinasi destinasi;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(destinasi.nama, style: teks.headlineMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 18,
              color: skema.onSurfaceVariant,
            ),
            const SizedBox(width: 4),
            // Expanded: lokasi yang panjang turun baris, bukan overflow.
            Expanded(
              child: Text(
                destinasi.lokasi,
                style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.confirmation_number_outlined),
            title: Text(destinasi.tiketTeks),
            subtitle: const Text('Tiket masuk (harga contoh)'),
          ),
        ),
        const SizedBox(height: 16),
        Text('Tentang destinasi', style: teks.titleMedium),
        const SizedBox(height: 8),
        Text(destinasi.deskripsi, style: teks.bodyLarge),
      ],
    );
  }
}
