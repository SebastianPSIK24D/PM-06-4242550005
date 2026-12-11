import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_06_4242550005/main.dart';

void main() {
  testWidgets('Tidak ada overflow pada lebar 360 sampai 1280 dp', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (final double lebar in [360, 600, 840, 1280]) {
      tester.view.physicalSize = Size(lebar, 800);
      await tester.pumpWidget(const WisataApp());

      for (final String lokasi in [
        '/',
        '/destinasi/1',
        '/destinasi/99', // ID tidak dikenal
        '/tentang',
      ]) {
        router.go(lokasi);
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: 'Overflow di $lokasi pada lebar $lebar dp',
        );
      }
    }
  });
}
