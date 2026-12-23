import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:style_sync/screens/booking/reservation_canceled_screen.dart';

void main() {
  group('ReservaCancelada', () {
    testWidgets('muestra el mensaje de cancelación y las acciones', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: ReservaCancelada()),
      );

      expect(find.text('Reserva cancelada'), findsOneWidget);
      expect(
        find.textContaining('Tu cita se ha cancelado correctamente'),
        findsOneWidget,
      );
      expect(find.text('VOLVER'), findsOneWidget);
      expect(find.text('VOLVER AL INICIO'), findsOneWidget);
      expect(find.byIcon(Icons.cancel_outlined), findsOneWidget);
    });

    testWidgets('el botón VOLVER regresa a la pantalla anterior', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ReservaCancelada(),
                    ),
                  ),
                  child: const Text('Ir a cancelada'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Ir a cancelada'));
      await tester.pumpAndSettle();
      expect(find.text('Reserva cancelada'), findsOneWidget);

      await tester.tap(find.text('VOLVER'));
      await tester.pumpAndSettle();
      expect(find.text('Ir a cancelada'), findsOneWidget);
    });
  });
}
