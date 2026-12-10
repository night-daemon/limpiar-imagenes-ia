import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:crypto/crypto.dart';

const maxPixels = 12000000;

class Fingerprint {
  final int width, height;
  final String hash;
  const Fingerprint(this.width, this.height, this.hash);
  bool same(Fingerprint other) =>
      width == other.width && height == other.height && hash == other.hash;
}

Future<Fingerprint> fingerprint(Uint8List bytes) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
  ui.ImageDescriptor? descriptor;
  ui.Codec? codec;
  ui.Image? image;
  try {
    final d = await ui.ImageDescriptor.encoded(buffer);
    descriptor = d;
    if (d.width <= 0 || d.height <= 0 || d.width * d.height > maxPixels) {
      throw StateError(
        'La imagen supera el límite del piloto (12 MP). No se reduce su resolución.',
      );
    }
    final c = await d.instantiateCodec();
    codec = c;
    if (c.frameCount != 1) throw StateError('Imágenes animadas no admitidas.');
    final frame = await c.getNextFrame();
    image = frame.image;
    final pixels = await image.toByteData(
      format: ui.ImageByteFormat.rawStraightRgba,
    );
    if (pixels == null) throw StateError('No se pudo comprobar la calidad.');
    return Fingerprint(
      image.width,
      image.height,
      sha256
          .convert(
            pixels.buffer.asUint8List(
              pixels.offsetInBytes,
              pixels.lengthInBytes,
            ),
          )
          .toString(),
    );
  } finally {
    image?.dispose();
    codec?.dispose();
    descriptor?.dispose();
    buffer.dispose();
  }
}
