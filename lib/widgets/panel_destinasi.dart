import 'package:flutter/material.dart';

import '../data.dart';

/// Gambar destinasi dengan label kategori yang ditumpuk di atasnya (Stack).
/// Jika gambar tidak ada atau gagal dimuat, dipakai ikon dan warna.
class PanelDestinasi extends StatelessWidget {
  const PanelDestinasi({
    super.key,
    required this.destinasi,
    this.ukuranIkon = 56,
  });

  final Destinasi destinasi;

  /// Ukuran ikon cadangan.
  final double ukuranIkon;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    // Salinan lokal agar tipenya otomatis non-null setelah dicek.
    final String? path = destinasi.gambar;
    final Widget cadangan = _LatarIkon(
      destinasi: destinasi,
      ukuranIkon: ukuranIkon,
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        if (path == null)
          cadangan
        else
          Image.asset(
            path,
            fit: BoxFit.cover,
            // Jika file tidak ditemukan, tampilkan ikon dan warna.
            errorBuilder: (context, error, stackTrace) => cadangan,
          ),
        Positioned(
          top: 8,
          left: 8,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: skema.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                destinasi.kategori,
                style: teks.labelSmall?.copyWith(color: skema.onSurface),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Latar cadangan: warna destinasi dengan ikon di tengah.
class _LatarIkon extends StatelessWidget {
  const _LatarIkon({required this.destinasi, required this.ukuranIkon});

  final Destinasi destinasi;
  final double ukuranIkon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: destinasi.warna,
      child: Center(
        child: Icon(destinasi.ikon, size: ukuranIkon, color: Colors.white),
      ),
    );
  }
}