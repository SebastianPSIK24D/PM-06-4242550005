import 'package:flutter/material.dart';

const String namaPembuat = 'Sebastian Saut Marulitua Sinaga';
const String nimPembuat = '4242550005';

/// Tab kedua: keterangan aplikasi dan pembuatnya.
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang')),
      body: Align(
        alignment: Alignment.topCenter,
        // Konten dibatasi lebarnya agar tetap nyaman dibaca di layar lebar.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 160,
                  // Stack: judul ditumpuk di atas latar berwarna.
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(color: skema.primaryContainer),
                      Positioned(
                        top: 16,
                        right: 16,
                        child: Icon(
                          Icons.landscape,
                          size: 64,
                          color: skema.onPrimaryContainer,
                        ),
                      ),
                      Positioned(
                        left: 16,
                        bottom: 16,
                        child: Text(
                          'Jelajah Sumut',
                          style: teks.headlineMedium?.copyWith(
                            color: skema.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Panduan singkat destinasi wisata Sumatera Utara, dibuat '
                'untuk latihan layout responsif dan navigasi di Flutter.',
                style: teks.bodyLarge,
              ),
              const SizedBox(height: 16),
              const Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.person_outline),
                      title: Text(namaPembuat),
                      subtitle: Text('Pembuat'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.badge_outlined),
                      title: Text(nimPembuat),
                      subtitle: Text('NIM'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.school_outlined),
                      title: Text('Pemrograman Mobile'),
                      subtitle: Text('Mata kuliah'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
