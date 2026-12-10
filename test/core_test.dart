import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/core/container.dart';
import 'package:onecleania/core/privacy.dart';

List<int> tiff(int orientation) => [
  73,
  73,
  42,
  0,
  8,
  0,
  0,
  0,
  1,
  0,
  18,
  1,
  3,
  0,
  1,
  0,
  0,
  0,
  orientation,
  0,
  0,
  0,
  0,
  0,
  0,
  0,
];
Uint8List jpeg({int? orientation, bool app11 = false, bool xmp = false}) {
  final exif =
      orientation == null
          ? <int>[]
          : [255, 225, 0, 34, 69, 120, 105, 102, 0, 0, ...tiff(orientation)];
  return Uint8List.fromList([
    255,
    216,
    ...exif,
    if (app11) ...[255, 235, 0, 4, 74, 80],
    if (xmp) ...[255, 225, 0, 4, 88, 77],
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
}

void main() {
  test('EXIF normal se retira sin cambiar los datos restantes', () {
    final b = jpeg(orientation: 1), before = Uint8List.fromList(b);
    final r = removePrivateExif(b);
    expect(r.removed, 1);
    expect(r.bytes, jpeg());
    expect(b, before);
  });
  test(
    'sin EXIF se conserva exactamente',
    () => expect(removePrivateExif(jpeg()).bytes, jpeg()),
  );
  test('orientación especial se conserva intacta', () {
    final original = jpeg(orientation: 6);
    final before = Uint8List.fromList(original);

    final result = removePrivateExif(original);

    expect(result.removed, 0);
    expect(result.bytes, orderedEquals(before));
    expect(original, orderedEquals(before));
  });
  test('APP11 desconocido se conserva, EXIF se retira', () {
    final original = jpeg(app11: true, orientation: 1);
    final before = Uint8List.fromList(original);

    final result = removePrivateExif(original);

    // El EXIF se retira (1 segmento), el APP11 desconocido se conserva
    expect(result.removed, 1);
    expect(result.bytes, isNot(orderedEquals(before)));
    // El APP11 sigue en el resultado: verifica que el byte 0xFF 0xEB está presente
    expect(
      _containsBytes(result.bytes, [0xFF, 0xEB, 0x00, 0x04, 0x4A, 0x50]),
      isTrue,
    );
    // El EXIF ya no está
    expect(inspect(result.bytes).exifCount, 0);
    // El original no se modifica
    expect(original, orderedEquals(before));
  });
  test('XMP ambiguo se conserva, EXIF se retira', () {
    final original = jpeg(xmp: true, orientation: 1);
    final before = Uint8List.fromList(original);

    final result = removePrivateExif(original);

    expect(result.removed, 1);
    expect(inspect(result.bytes).exifCount, 0);
    // El XMP sigue: busca la secuencia 0xFF 0xE1 0x00 0x04 0x58 0x4D ('XM')
    expect(
      _containsBytes(result.bytes, [0xFF, 0xE1, 0x00, 0x04, 0x58, 0x4D]),
      isTrue,
    );
    expect(original, orderedEquals(before));
  });
  test(
    'JPEG truncado se rechaza',
    () => expect(
      () => inspect(Uint8List.fromList(jpeg().sublist(0, 10))),
      throwsFormatException,
    ),
  );
  test(
    'datos al final se rechazan',
    () => expect(
      () => inspect(Uint8List.fromList([...jpeg(), 0])),
      throwsFormatException,
    ),
  );
  test(
    'identificación por contenido',
    () => expect(inspect(jpeg()).kind, ImageKind.jpeg),
  );
  test(
    'CRC32 PNG estándar',
    () => expect(
      crc32(Uint8List.fromList('123456789'.codeUnits), 0, 9),
      0xcbf43926,
    ),
  );
}

bool _containsBytes(Uint8List b, List<int> pattern) {
  if (pattern.isEmpty || pattern.length > b.length) return false;
  for (var i = 0; i <= b.length - pattern.length; i++) {
    var match = true;
    for (var j = 0; j < pattern.length; j++) {
      if (b[i + j] != pattern[j]) {
        match = false;
        break;
      }
    }
    if (match) return true;
  }
  return false;
}
