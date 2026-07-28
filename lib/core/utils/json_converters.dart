import 'package:json_annotation/json_annotation.dart';

/// A [JsonConverter] that serializes [DateTime] to and from an ISO-8601 string.
///
/// Usage with Freezed / JsonSerializable:
/// ```dart
/// @freezed
/// class MyModel with _$MyModel {
///   const factory MyModel({
///     @DateTimeJsonConverter() required DateTime createdAt,
///   }) = _MyModel;
///
///   factory MyModel.fromJson(Map<String, dynamic> json) =>
///       _$MyModelFromJson(json);
/// }
/// ```
class DateTimeJsonConverter implements JsonConverter<DateTime, String> {
  const DateTimeJsonConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(json);

  @override
  String toJson(DateTime object) => object.toIso8601String();
}

/// A [JsonConverter] that serializes a nullable [DateTime] to and from an
/// ISO-8601 string, treating `null` JSON values as `null`.
///
/// Usage with Freezed / JsonSerializable:
/// ```dart
/// @freezed
/// class MyModel with _$MyModel {
///   const factory MyModel({
///     @NullableDateTimeJsonConverter() DateTime? updatedAt,
///   }) = _MyModel;
///
///   factory MyModel.fromJson(Map<String, dynamic> json) =>
///       _$MyModelFromJson(json);
/// }
/// ```
class NullableDateTimeJsonConverter
    implements JsonConverter<DateTime?, String?> {
  const NullableDateTimeJsonConverter();

  @override
  DateTime? fromJson(String? json) =>
      json == null ? null : DateTime.parse(json);

  @override
  String? toJson(DateTime? object) => object?.toIso8601String();
}
