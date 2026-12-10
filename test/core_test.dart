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
  test(
    'orientación especial se bloquea',
    () =>
        expect(() => removePrivateExif(jpeg(orientation: 6)), throwsStateError),
  );
  test(
    'APP11 no se altera',
    () => expect(
      () => removePrivateExif(jpeg(app11: true, orientation: 1)),
      throwsStateError,
    ),
  );
  test(
    'XMP ambiguo no se altera',
    () => expect(
      () => removePrivateExif(jpeg(xmp: true, orientation: 1)),
      throwsStateError,
    ),
  );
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
