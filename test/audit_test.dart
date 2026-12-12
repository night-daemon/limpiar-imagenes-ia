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
  test('empty input fails without mutating input', () {
    final empty = Uint8List(0);
    expect(() => auditBytes(empty), throwsFormatException);
    expect(empty, isEmpty);
  });
  test('unknown format fails without mutating input', () {
    final unknown = Uint8List.fromList([0x00, 0x01, 0x02, 0x03, 0x04, 0x05]);
    final before = Uint8List.fromList(unknown);
    expect(() => auditBytes(unknown), throwsFormatException);
    expect(unknown, before);
  });
  test('truncated JPEG fails without mutating input', () {
    final truncated = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xEB, 0x00, 0x10]);
    final before = Uint8List.fromList(truncated);
    expect(() => auditBytes(truncated), throwsFormatException);
    expect(truncated, before);
  });
}
