import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/main.dart';
void main(){testWidgets('inicio disponible', (tester) async {
  await tester.pumpWidget(const OneCleanApp());
  expect(find.text('oneCleanIA'),findsOneWidget);
  expect(find.text('Seleccionar fotografía'),findsOneWidget);
});}
