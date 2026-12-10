import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:onecleania/core/container.dart';
import 'package:onecleania/core/privacy.dart';
import 'package:onecleania/core/quality.dart';

// Small real images generated with Pillow; EXIF orientation=1 and Make.
const fixtures = <String, String>{
  'png':
      'iVBORw0KGgoAAAANSUhEUgAAAAQAAAAECAIAAAAmkwkpAAAAMmVYSWZNTQAqAAAACAACAQ8AAgAAAAsAAAAmARIAAwAAAAEAAQAAAAAAAFFBIGZpeHR1cmUAAJCXQ4MAAAAXSURBVHicY2T4b8TzjR2CWAxuyBDBAQC//REXxjY6NgAAAABJRU5ErkJggg==',
  'jpeg':
      '/9j/4AAQSkZJRgABAQAAAQABAAD/4QA6RXhpZgAATU0AKgAAAAgAAgEPAAIAAAALAAAAJgESAAMAAAABAAEAAAAAAABRQSBmaXh0dXJlAAD/2wBDAAgGBgcGBQgHBwcJCQgKDBQNDAsLDBkSEw8UHRofHh0aHBwgJC4nICIsIxwcKDcpLDAxNDQ0Hyc5PTgyPC4zNDL/2wBDAQkJCQwLDBgNDRgyIRwhMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjL/wAARCAAEAAQDASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwC208metFFFZxo07L3V9w6eDw/Iv3cfuR//2Q==',
  'webp':
      'UklGRoIAAABXRUJQVlA4WAoAAAAIAAAAAwAAAwAAVlA4TCoAAAAvA8AAAH8gJEj+H6YavTAMP5CZ/8xyIAiAWNCiRYsWLVq06Ijof4ByugNFWElGMgAAAE1NACoAAAAIAAIBDwACAAAACwAAACYBEgADAAAAAQABAAAAAAAAUUEgZml4dHVyZQAA',
};
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final item in fixtures.entries) {
    test('real image: ${item.key}', () async {
      final original = base64Decode(item.value);
      final copy = Uint8List.fromList(original);
      final input = inspect(original);
      expect(input.exifCount, 1);
      final output = removePrivateExif(original);
      expect(output.removed, 1);
      expect(inspect(output.bytes).exifCount, 0);
      final a = await fingerprint(original);
      final b = await fingerprint(output.bytes);
      expect(a.width, 4);
      expect(a.height, 4);
      expect(a.same(b), isTrue);
      expect(original, copy);
    });
  }
}
