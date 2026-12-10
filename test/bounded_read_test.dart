import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/core/bounded_read.dart';

void main() {
  test('preserves exact bytes across chunks', () async {
    expect(
      await readBounded(
        Stream.fromIterable([
          [1, 2],
          [3, 4],
        ]),
        limit: 4,
      ),
      [1, 2, 3, 4],
    );
  });
  test('rejects actual length over budget', () async {
    await expectLater(
      readBounded(
        Stream.fromIterable([
          [1, 2],
          [3, 4, 5],
        ]),
        limit: 4,
      ),
      throwsStateError,
    );
  });
  test('rejects empty stream', () async {
    await expectLater(
      readBounded(const Stream<List<int>>.empty()),
      throwsFormatException,
    );
  });
  test('propagates provider read errors', () async {
    await expectLater(
      readBounded(Stream<List<int>>.error(StateError('provider'))),
      throwsStateError,
    );
  });
  test('rejects invalid budget', () async {
    await expectLater(
      readBounded(const Stream<List<int>>.empty(), limit: 0),
      throwsArgumentError,
    );
  });
}
