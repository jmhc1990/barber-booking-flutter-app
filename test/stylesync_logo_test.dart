import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/widgets/stylesync_logo.dart';

void main() {
  testWidgets('logo alternativo muestra las tijeras', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StyleSyncLogo())),
    );
    expect(find.byIcon(Icons.content_cut), findsOneWidget);
    expect(
      find.bySemanticsLabel('Logo alternativo de StyleSync'),
      findsOneWidget,
    );
  });
}
