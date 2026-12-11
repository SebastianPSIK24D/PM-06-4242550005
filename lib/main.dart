// Aplikasi wisata Sumatera Utara responsif dan multi-screen

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'halaman_daftar.dart';
import 'halaman_tentang.dart';
import 'ukuran_layar.dart';

// Warna benih tema; warna lain diambil dari ColorScheme.
const Color warnaBenih = Color(0xFF00796B);

void main() => runApp(const WisataApp());

/// Konfigurasi rute: dua tab (Destinasi dan Tentang).
final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HalamanDaftar(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tentang',
              builder: (context, state) => const HalamanTentang(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class WisataApp extends StatelessWidget {
  const WisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Jelajah Sumut',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: warnaBenih),
      ),
      routerConfig: router,
    );
  }
}

/// Satu tujuan navigasi: ikon biasa, ikon terpilih, dan label.
typedef Tujuan = ({IconData ikon, IconData ikonAktif, String label});

const List<Tujuan> _daftarTujuan = [
  (ikon: Icons.explore_outlined, ikonAktif: Icons.explore, label: 'Destinasi'),
  (ikon: Icons.info_outline, ikonAktif: Icons.info, label: 'Tentang'),
];

/// Kerangka navigasi: NavigationBar di ponsel, NavigationRail di layar lebar.
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _pilih(int indeks) {
    // Menekan tab yang sama kembali ke halaman awal tab itu.
    shell.goBranch(indeks, initialLocation: indeks == shell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    // MediaQuery: yang diukur adalah lebar seluruh jendela aplikasi.
    final double lebar = MediaQuery.sizeOf(context).width;

    if (lebar >= batasLayarLebar) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilih,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final Tujuan t in _daftarTujuan)
                  NavigationRailDestination(
                    icon: Icon(t.ikon),
                    selectedIcon: Icon(t.ikonAktif),
                    label: Text(t.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilih,
        destinations: [
          for (final Tujuan t in _daftarTujuan)
            NavigationDestination(
              icon: Icon(t.ikon),
              selectedIcon: Icon(t.ikonAktif),
              label: t.label,
            ),
        ],
      ),
    );
  }
}
