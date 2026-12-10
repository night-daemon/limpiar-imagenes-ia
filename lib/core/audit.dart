import 'dart:typed_data';
import 'container.dart';

class AuditEntry {
  final String format;
  final int exifSegments;
  final bool possibleCredentials;
  final bool specialStructure;
  const AuditEntry(
    this.format,
    this.exifSegments,
    this.possibleCredentials,
    this.specialStructure,
  );
  factory AuditEntry.fromBytes(Uint8List bytes) {
    final info = inspect(bytes);
    return AuditEntry(
      info.kind.name.toUpperCase(),
      info.exifCount,
      info.credentialsPossible,
      info.complex,
    );
  }
  String get summary =>
      '$format · EXIF: $exifSegments · '
      '${possibleCredentials ? "Posible credencial" : "Sin contenedor reconocido"}'
      '${specialStructure ? " · Estructura especial" : ""}';
}

// Read-only audit: no bytes are rewritten or exported.
AuditEntry auditBytes(Uint8List bytes) => AuditEntry.fromBytes(bytes);
