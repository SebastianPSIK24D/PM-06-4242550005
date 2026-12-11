import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data.dart';
import 'panel_destinasi.dart';

/// Kartu satu destinasi di grid, ditekan untuk membuka detail
class KartuDestinasi extends StatelessWidget {
  const KartuDestinasi({super.key, required this.destinasi});

  final Destinasi destinasi;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/destinasi/${destinasi.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Expanded: gambar mengisi sisa tinggi, jadi teks tidak overflow.
            Expanded(child: PanelDestinasi(destinasi: destinasi)),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    destinasi.nama,
                    style: teks.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    destinasi.lokasi,
                    style: teks.bodySmall?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    destinasi.tiketTeks,
                    style: teks.labelLarge?.copyWith(color: skema.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
