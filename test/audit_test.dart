import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/core/audit.dart';

Uint8List fixture({bool credential = false}) => Uint8List.fromList([
  255,
  216,
  if (credential) ...[255, 235, 0, 4, 74, 80],
  255,
  218,
  0,
  2,
  1,
  2,
  255,
  0,
  3,
  255,
  217,
]);
void main() {
  test('audit does not mutate input', () {
    final b = fixture(credential: true), before = Uint8List.fromList(b);
    final a = auditBytes(b);
    expect(a.possibleCredentials, isTrue);
    expect(a.format, 'JPEG');
    expect(b, before);
  });
  test('absence of recognized container is not authenticity', () {
    final a = auditBytes(fixture());
    expect(a.summary, contains('Sin contenedor reconocido'));
    expect(a.summary, isNot(contains('auténtica')));
  });
  test('malformed file fails', () {
    expect(() => auditBytes(Uint8List(16)), throwsFormatException);
  });
}
