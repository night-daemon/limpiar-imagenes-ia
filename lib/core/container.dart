import 'dart:typed_data';

const maxFileBytes = 24 * 1024 * 1024;

enum ImageKind { jpeg, png, webp }

class Segment {
  final int start, end, data, size;
  final String kind;
  const Segment(this.start, this.end, this.data, this.size, this.kind);
}

class Inspection {
  final ImageKind kind;
  final List<Segment> segments;
  final bool credentialsPossible;
  final bool complex;
  const Inspection(
    this.kind,
    this.segments,
    this.credentialsPossible,
    this.complex,
  );
  int get exifCount => segments.where((s) => s.kind == 'EXIF').length;
  String get extension => kind == ImageKind.jpeg ? 'jpg' : kind.name;
}

bool starts(Uint8List b, int offset, List<int> prefix) {
  if (offset < 0 || offset + prefix.length > b.length) return false;
  for (var i = 0; i < prefix.length; i++) {
    if (b[offset + i] != prefix[i]) return false;
  }
  return true;
}

int u16(Uint8List b, int o) => (b[o] << 8) | b[o + 1];
int u32(Uint8List b, int o, [Endian endian = Endian.big]) =>
    ByteData.sublistView(b).getUint32(o, endian);
String ascii(Uint8List b, int o, int n) =>
    String.fromCharCodes(b.sublist(o, o + n));
Never invalid() =>
    throw const FormatException(
      'Archivo no compatible, incompleto o corrupto.',
    );

Inspection inspect(Uint8List b) {
  if (b.length < 12 || b.length > maxFileBytes) invalid();
  if (starts(b, 0, [255, 216])) return _jpeg(b);
  if (starts(b, 0, [137, 80, 78, 71, 13, 10, 26, 10])) return _png(b);
  if (ascii(b, 0, 4) == 'RIFF' && ascii(b, 8, 4) == 'WEBP') return _webp(b);
  return invalid();
}

// Examine all JPEG marker segments, including markers between progressive scans.
// Unknown APP11 data is treated conservatively as possible provenance.
Inspection _jpeg(Uint8List b) {
  final segments = <Segment>[];
  var p = 2, inScan = false, sawScan = false, possible = false, complex = false;
  while (p < b.length) {
    if (inScan) {
      if (b[p++] != 255) continue;
      final start = p - 1;
      while (p < b.length && b[p] == 255) {
        p++;
      }
      if (p >= b.length) invalid();
      final marker = b[p];
      if (marker == 0 || (marker >= 208 && marker <= 215)) {
        p++;
        continue;
      }
      p = start;
      inScan = false;
    }
    final start = p;
    if (b[p++] != 255) invalid();
    while (p < b.length && b[p] == 255) {
      p++;
    }
    if (p >= b.length) invalid();
    final m = b[p++];
    if (m == 217) {
      if (!sawScan || p != b.length) invalid();
      return Inspection(ImageKind.jpeg, segments, possible, complex);
    }
    if (m == 216 || m == 0 || m == 1 || (m >= 208 && m <= 215)) invalid();
    if (p + 2 > b.length) invalid();
    final len = u16(b, p);
    if (len < 2 || p + len > b.length) invalid();
    final data = p + 2, end = p + len;
    if (m == 225 &&
        starts(b, data, [69, 120, 105, 102, 0, 0]) &&
        end - data >= 6) {
      segments.add(Segment(start, end, data + 6, end - data - 6, 'EXIF'));
    }
    if (m == 235) {
      possible = true;
      // Solo marcar como C2PA si contiene la firma JUMBF/C2PA
      final isC2pa =
          starts(b, data, [0x6A, 0x75, 0x6D, 0x62]) || // 'jumb'
          starts(b, data, [0x63, 0x32, 0x70, 0x61]); // 'c2pa'
      if (isC2pa)
        segments.add(Segment(start, end, data, end - data, 'C2PA'));
      else
        complex = true; // APP11 desconocido: no tocar
    }
    // MPF / HDR gain maps can depend on offsets into the file.
    if (m == 226 && starts(b, data, [77, 80, 70, 0])) complex = true;
    if (m == 225 &&
        !(end - data >= 6 && starts(b, data, [69, 120, 105, 102, 0, 0]))) {
      // XMP can contain remote provenance references or complex image data.
      complex = true;
    }
    p = end;
    if (m == 218) {
      inScan = true;
      sawScan = true;
    }
  }
  return invalid();
}

int crc32(Uint8List b, int start, int end) {
  var c = 0xffffffff;
  for (var i = start; i < end; i++) {
    c ^= b[i];
    for (var j = 0; j < 8; j++) {
      c = ((c >>> 1) ^ ((c & 1) == 1 ? 0xedb88320 : 0));
    }
  }
  return (c ^ 0xffffffff) & 0xffffffff;
}

Inspection _png(Uint8List b) {
  final segments = <Segment>[];
  var p = 8,
      possible = false,
      complex = false,
      sawHeader = false,
      sawData = false;
  while (p + 12 <= b.length) {
    final len = u32(b, p), type = ascii(b, p + 4, 4), data = p + 8;
    if (len > b.length - p - 12) invalid();
    final end = data + len + 4;
    if (crc32(b, p + 4, end - 4) != u32(b, end - 4)) invalid();
    if (!sawHeader) {
      if (type != 'IHDR' || len != 13) invalid();
      sawHeader = true;
    }
    if (type == 'IDAT') sawData = true;
    if (type == 'caBX') {
      possible = true;
      segments.add(Segment(p, end, data, len, 'C2PA'));
    }
    if (type == 'iTXt' || type == 'zTXt' || type == 'tEXt')
      segments.add(Segment(p, end, data, len, 'TEXT'));
    if (type == 'acTL' || type == 'fcTL' || type == 'fdAT') complex = true;
    if (type == 'eXIf') segments.add(Segment(p, end, data, len, 'EXIF'));
    if (type == 'IEND') {
      if (len != 0 || !sawData || end != b.length) invalid();
      return Inspection(ImageKind.png, segments, possible, complex);
    }
    p = end;
  }
  return invalid();
}

Inspection _webp(Uint8List b) {
  if (u32(b, 4, Endian.little) + 8 != b.length) invalid();
  final segments = <Segment>[];
  var p = 12, possible = false, complex = false, sawImage = false;
  while (p + 8 <= b.length) {
    final type = ascii(b, p, 4),
        len = u32(b, p + 4, Endian.little),
        data = p + 8;
    if (len > b.length - data) invalid();
    final end = data + len + (len & 1);
    if (end > b.length) invalid();
    if (type == 'C2PA') {
      possible = true;
      segments.add(Segment(p, end, data, len, 'C2PA'));
    }
    if (type == 'XMP ' || type == 'ANIM' || type == 'ANMF') complex = true;
    if (type == 'VP8 ' || type == 'VP8L') sawImage = true;
    if (type == 'EXIF') {
      final skip =
          starts(b, data, [69, 120, 105, 102, 0, 0]) && len >= 6 ? 6 : 0;
      segments.add(Segment(p, end, data + skip, len - skip, 'EXIF'));
    }
    if (type == 'VP8X') {
      if (len != 10) invalid();
      if ((b[data] & 2) != 0) complex = true;
    }
    p = end;
  }
  if (p != b.length || !sawImage) invalid();
  return Inspection(ImageKind.webp, segments, possible, complex);
}
