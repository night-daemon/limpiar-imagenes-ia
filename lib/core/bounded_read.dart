import 'dart:typed_data';
import 'container.dart';

/// Enforce the budget on bytes actually received, not on provider metadata.
/// Leaving await-for on error cancels the stream subscription.
Future<Uint8List> readBounded(
  Stream<List<int>> chunks, {
  int limit = maxFileBytes,
}) async {
  if (limit <= 0) throw ArgumentError.value(limit, 'limit');
  final out = BytesBuilder(copy: true);
  await for (final chunk in chunks) {
    if (chunk.length > limit - out.length) {
      throw StateError(
        'El archivo supera el límite permitido. No se ha reducido ni modificado.',
      );
    }
    out.add(chunk);
  }
  if (out.isEmpty) throw const FormatException('El archivo está vacío.');
  return out.takeBytes();
}
