import 'package:flutter/material.dart';

const String namaPembuat = 'Sebastian Saut Marulitua Sinaga';
const String nimPembuat = '4242550005';

/// Tab kedua: keterangan aplikasi dan pembuatnya.
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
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
              const _HeaderTentang(),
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

/// Header halaman tentang: foto dengan judul yang ditumpuk di atasnya (Stack).
class _HeaderTentang extends StatelessWidget {
  const _HeaderTentang();

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    // Cadangan jika gambar tidak ada: warna tema dengan ikon.
    final Widget cadangan = ColoredBox(
      color: skema.primaryContainer,
      child: Align(
        alignment: Alignment.topRight,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Icon(
            Icons.landscape,
            size: 64,
            color: skema.onPrimaryContainer,
          ),
        ),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 160,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/jelajah_sumut.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => cadangan,
            ),
            // Lapisan gelap di bagian bawah agar judul tetap terbaca.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54],
                ),
              ),
            ),
            Positioned(
              left: 16,
              bottom: 16,
              child: Text(
                'Jelajah Sumut',
                style: teks.headlineMedium?.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}