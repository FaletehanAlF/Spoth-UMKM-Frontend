import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spoth_umkm/widgets/success_check_animation.dart';

void main() {
  testWidgets('centang sukses tetap hijau setelah animasi selesai', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: RepaintBoundary(
              key: ValueKey('cek-sukses'),
              child: SuccessCheckAnimation(size: 72),
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(const ValueKey('cek-sukses')),
    );
    final image = await tester.runAsync(
      () => boundary.toImage(pixelRatio: 1),
    );
    expect(image, isNotNull);

    final data = await tester.runAsync(
      () => image!.toByteData(format: ui.ImageByteFormat.rawRgba),
    );

    expect(data, isNotNull);

    var pikselHijau = 0;
    final bytes = data!;
    for (var i = 0; i < bytes.lengthInBytes; i += 4) {
      final merah = bytes.getUint8(i);
      final hijau = bytes.getUint8(i + 1);
      final biru = bytes.getUint8(i + 2);
      final alfa = bytes.getUint8(i + 3);

      if (alfa > 0 && hijau > 100 && hijau > merah + 30 && hijau > biru + 30) {
        pikselHijau += 1;
      }
    }

    // Kalau trim path salah, centang tergambar lalu hilang dan hasilnya 0.
    expect(pikselHijau, greaterThan(0));
  });
}
