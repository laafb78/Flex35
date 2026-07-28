import 'package:flex35/core/utils/json_converters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DateTimeJsonConverter', () {
    const converter = DateTimeJsonConverter();

    test('fromJson parses ISO-8601 string to DateTime', () {
      final result = converter.fromJson('2024-01-15T10:30:00.000Z');
      expect(result, DateTime.parse('2024-01-15T10:30:00.000Z'));
    });

    test('toJson serializes DateTime to ISO-8601 string', () {
      final dt = DateTime.utc(2024, 1, 15, 10, 30);
      expect(converter.toJson(dt), dt.toIso8601String());
    });
  });

  group('NullableDateTimeJsonConverter', () {
    const converter = NullableDateTimeJsonConverter();

    test('fromJson returns null for null input', () {
      expect(converter.fromJson(null), isNull);
    });

    test('fromJson parses ISO-8601 string to DateTime', () {
      final result = converter.fromJson('2024-01-15T10:30:00.000Z');
      expect(result, DateTime.parse('2024-01-15T10:30:00.000Z'));
    });

    test('toJson returns null for null DateTime', () {
      expect(converter.toJson(null), isNull);
    });

    test('toJson serializes DateTime to ISO-8601 string', () {
      final dt = DateTime.utc(2024, 1, 15, 10, 30);
      expect(converter.toJson(dt), dt.toIso8601String());
    });
  });
}
