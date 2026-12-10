import 'dart:typed_data';
import 'package:crypto/crypto.dart';

/// A match is a local record of identical file bytes, not proof of origin.
enum ProvenanceStatus { registered, unknown }

class LocalProvenanceResult {
  final String fingerprint;
  final ProvenanceStatus status;
  final String? source;

  const LocalProvenanceResult({
    required this.fingerprint,
    required this.status,
    this.source,
  });
}

/// Session-only registry of user-declared sources. No network, file writes,
/// watermark detection, inference or pixel localization.
class LocalProvenanceInspector {
  final Map<String, String> _knownImages = {};

  String fingerprint(Uint8List image) => sha256.convert(image).toString();

  int get count => _knownImages.length;

  void register(Uint8List image, String source) {
    final label = source.trim();
    if (image.isEmpty) throw ArgumentError('Empty file');
    if (label.isEmpty || label.length > 120) {
      throw ArgumentError('Source must contain 1 to 120 characters');
    }
    _knownImages[fingerprint(image)] = label;
  }

  LocalProvenanceResult inspect(Uint8List image) {
    final hash = fingerprint(image);
    final source = _knownImages[hash];
    return LocalProvenanceResult(
      fingerprint: hash,
      status:
          source == null
              ? ProvenanceStatus.unknown
              : ProvenanceStatus.registered,
      source: source,
    );
  }

  bool forget(Uint8List image) =>
      _knownImages.remove(fingerprint(image)) != null;

  void clear() => _knownImages.clear();
}
