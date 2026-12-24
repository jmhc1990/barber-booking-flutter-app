import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/widgets/stylesync_logo.dart';

void main() {
  testWidgets('logo calavera con cuernos y tijeras en ojos y nariz', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StyleSyncLogo())),
    );
    expect(find.byType(CustomPaint), findsWidgets);
    expect(
      find.bySemanticsLabel(RegExp('calavera con cuernos')),
      findsOneWidget,
    );
  });

  testWidgets('fondo vintage no tapa el contenido del login', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: VintageBarberBackground(
            isDark: true,
            child: Center(child: Text('Iniciar sesion')),
          ),
        ),
      ),
    );
    expect(find.text('Iniciar sesion'), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });
}
