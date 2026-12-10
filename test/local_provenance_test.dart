import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/core/local_provenance.dart';

void main() {
  late LocalProvenanceInspector registry;
  Uint8List bytes(String value) => Uint8List.fromList(utf8.encode(value));

  setUp(() => registry = LocalProvenanceInspector());

  test('SHA-256 known answer', () {
    expect(
      registry.fingerprint(bytes('abc')),
      'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
    );
  });

  test('unknown is not a negative watermark result', () {
    final result = registry.inspect(bytes('not registered'));
    expect(result.status, ProvenanceStatus.unknown);
    expect(result.source, isNull);
  });

  test('identical bytes match a user-declared source', () {
    registry.register(bytes('image'), '  My original  ');
    final result = registry.inspect(bytes('image'));
    expect(result.status, ProvenanceStatus.registered);
    expect(result.source, 'My original');
    expect(registry.count, 1);
  });

  test('different bytes are unknown, without inference', () {
    registry.register(bytes('image'), 'Declared source');
    expect(registry.inspect(bytes('Image')).status, ProvenanceStatus.unknown);
  });

  test('inspection and registration do not mutate input', () {
    final input = bytes('image');
    final original = Uint8List.fromList(input);
    registry.register(input, 'Declared source');
    registry.inspect(input);
    expect(input, orderedEquals(original));
  });

  test('registering identical bytes replaces the declaration', () {
    registry.register(bytes('image'), 'First');
    registry.register(bytes('image'), 'Second');
    expect(registry.count, 1);
    expect(registry.inspect(bytes('image')).source, 'Second');
  });

  test('invalid registrations are rejected', () {
    expect(
      () => registry.register(Uint8List(0), 'Source'),
      throwsArgumentError,
    );
    expect(() => registry.register(bytes('image'), ' '), throwsArgumentError);
    expect(
      () => registry.register(bytes('image'), List.filled(121, 'x').join()),
      throwsArgumentError,
    );
    expect(registry.count, 0);
  });

  test('forget and clear remove records', () {
    registry.register(bytes('a'), 'A');
    registry.register(bytes('b'), 'B');
    expect(registry.forget(bytes('a')), isTrue);
    expect(registry.forget(bytes('a')), isFalse);
    expect(registry.inspect(bytes('a')).status, ProvenanceStatus.unknown);
    registry.clear();
    expect(registry.count, 0);
  });

  test('records do not persist across instances', () {
    registry.register(bytes('image'), 'Source');
    expect(
      LocalProvenanceInspector().inspect(bytes('image')).status,
      ProvenanceStatus.unknown,
    );
  });
}
