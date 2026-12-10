import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/core/container.dart';
import 'package:onecleania/core/quality.dart';
import 'real_images_test.dart' as samples;

// Deterministic synthetic RGBA PNG; avoids private photos and external assets.
List<int> int32(int value) {
  final data = ByteData(4)..setUint32(0, value);
  return data.buffer.asUint8List();
}

List<int> chunk(String name, List<int> data) {
  final body = Uint8List.fromList([...asciiEncode(name), ...data]);
  return [
    ...int32(data.length),
    ...body,
    ...int32(crc32(body, 0, body.length)),
  ];
}

List<int> asciiEncode(String name) => name.codeUnits;
Uint8List pattern({
  int width = 17,
  int height = 13,
  int redDelta = 0,
  int alpha = 255,
}) {
  final raw = <int>[];
  for (var y = 0; y < height; y++) {
    raw.add(0);
    for (var x = 0; x < width; x++) {
      raw.addAll([
        (x * 17 + y * 13 + (x == 0 && y == 0 ? redDelta : 0)) % 256,
        (x * 3 + y * 29) % 256,
        (x * 7 + y * 5) % 256,
        alpha,
      ]);
    }
  }
  return Uint8List.fromList([
    137,
    80,
    78,
    71,
    13,
    10,
    26,
    10,
    ...chunk('IHDR', [...int32(width), ...int32(height), 8, 6, 0, 0, 0]),
    ...chunk('IDAT', zlib.encode(raw)),
    ...chunk('IEND', []),
  ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('synthetic identical RGBA fingerprints agree', () async {
    final a = await fingerprint(pattern());
    final b = await fingerprint(pattern());
    expect(a.width, 17);
    expect(a.height, 13);
    expect(a.same(b), isTrue);
  });
  test('one changed color channel is not lossless', () async {
    final a = await fingerprint(pattern());
    final b = await fingerprint(pattern(redDelta: 1));
    expect(a.same(b), isFalse);
  });
  test('changed alpha is not lossless', () async {
    final a = await fingerprint(pattern());
    final b = await fingerprint(pattern(alpha: 128));
    expect(a.same(b), isFalse);
  });
  test('changed dimensions are not lossless', () async {
    final a = await fingerprint(pattern());
    final b = await fingerprint(pattern(width: 18));
    expect(a.same(b), isFalse);
  });
  test('malformed encoded input cannot pass quality verification', () async {
    await expectLater(fingerprint(Uint8List(32)), throwsA(anything));
  });
  test('all strict prefixes of three valid fixture files fail inspection', () {
    for (final entry in samples.fixtures.entries) {
      final b = base64Decode(entry.value);
      for (var n = 0; n < b.length; n++) {
        expect(
          () => inspect(Uint8List.sublistView(b, 0, n)),
          throwsFormatException,
          reason: '${entry.key}: truncated at $n',
        );
      }
    }
  });
  test('seeded unsupported inputs fail predictably without mutating bytes', () {
    final random = Random(20261209);
    for (var i = 0; i < 256; i++) {
      final b = Uint8List.fromList([
        0,
        0,
        ...List.generate(10 + i % 127, (_) => random.nextInt(256)),
      ]);
      final copy = Uint8List.fromList(b);
      expect(() => inspect(b), throwsFormatException);
      expect(b, copy);
    }
  });
  test('PNG checksum mismatch fails closed', () {
    final b = pattern();
    b[29] ^= 1;
    expect(() => inspect(b), throwsFormatException);
  });
}
