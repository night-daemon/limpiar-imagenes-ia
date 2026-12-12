import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/main.dart';

void main() {
  testWidgets('inicio disponible', (tester) async {
    await tester.pumpWidget(const OneCleanApp());
    expect(find.text('Limpiar Metadatos IA'), findsOneWidget);
    expect(find.text('Seleccionar fotografía'), findsOneWidget);
  });
  testWidgets('auditoría y cierre de sesión accesibles', (tester) async {
    await tester.pumpWidget(const OneCleanApp());
    expect(find.text('Auditar lote (solo lectura)'), findsOneWidget);
    await tester.tap(find.byTooltip('Cerrar sesión local'));
    await tester.pump();
    expect(
      find.text('Sesión cerrada. Los archivos del usuario se conservan.'),
      findsOneWidget,
    );
  });
  testWidgets('soporta escalado de texto en controles principales', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(1.5)),
        child: OneCleanApp(),
      ),
    );
    expect(find.text('Auditar lote (solo lectura)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
