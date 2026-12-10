import 'dart:typed_data';
import 'container.dart';

class PrivacyResult {
  final Uint8List bytes;
  final int removed;
  const PrivacyResult(this.bytes, this.removed);
}

// Only remove EXIF when the primary TIFF directory is interpretable and
// orientation is absent or normal. Never change a signed or complex asset.
bool normalOrientation(Uint8List b, Segment s) {
  final d = s.data, end = d + s.size;
  if (s.size < 8) return false;
  final little = starts(b, d, [73, 73]), big = starts(b, d, [77, 77]);
  if (!little && !big) return false;
  final e = little ? Endian.little : Endian.big;
  final view = ByteData.sublistView(b, d, end);
  if (view.getUint16(2, e) != 42) return false;
  final off = view.getUint32(4, e);
  if (off < 8 || off + 2 > s.size) return false;
  final n = view.getUint16(off, e);
  if (off + 2 + n * 12 + 4 > s.size) return false;
  var found = false;
  for (var i = 0; i < n; i++) {
    final p = off + 2 + 12 * i;
    if (view.getUint16(p, e) == 274) {
      if (found ||
          view.getUint16(p + 2, e) != 3 ||
          view.getUint32(p + 4, e) != 1 ||
          view.getUint16(p + 8, e) != 1)
        return false;
      found = true;
    }
  }
  return true;
}

PrivacyResult removePrivateExif(Uint8List source) {
  final info = inspect(source);
  if (info.credentialsPossible) {
    throw StateError(
      'Posibles credenciales de procedencia: se conserva el archivo firmado.',
    );
  }
  if (info.complex) {
    throw StateError(
      'Archivo con metadatos o estructuras especiales. Se conserva sin cambios.',
    );
  }
  if (info.exifCount == 0) return PrivacyResult(Uint8List.fromList(source), 0);
  if (info.exifCount != 1 || !normalOrientation(source, info.segments.single)) {
    throw StateError(
      'EXIF no compatible o con orientación especial: no se arriesga la calidad.',
    );
  }
  final s = info.segments.single;
  final out =
      BytesBuilder(copy: false)
        ..add(source.sublist(0, s.start))
        ..add(source.sublist(s.end));
  final result = out.takeBytes();
  if (info.kind == ImageKind.webp) {
    ByteData.sublistView(result).setUint32(4, result.length - 8, Endian.little);
    var p = 12;
    while (p + 8 <= result.length) {
      final n = u32(result, p + 4, Endian.little);
      if (ascii(result, p, 4) == 'VP8X') result[p + 8] &= ~8;
      p += 8 + n + (n & 1);
    }
  }
  final after = inspect(result);
  if (after.kind != info.kind || after.exifCount != 0) {
    throw StateError('Falló la verificación estructural.');
  }
  return PrivacyResult(result, 1);
}
