import 'package:flutter/material.dart';

import '../data.dart';

/// Pengganti gambar berupa warna dan ikon destinasi, dengan label kategori yang
/// ditumpuk di atasnya (Stack). Ukurannya mengikuti ruang dari induk.
class PanelDestinasi extends StatelessWidget {
  const PanelDestinasi({
    super.key,
    required this.destinasi,
    this.ukuranIkon = 56,
  });

  final Destinasi destinasi;
  final double ukuranIkon;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: destinasi.warna),
        Center(
          child: Icon(destinasi.ikon, size: ukuranIkon, color: Colors.white),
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
