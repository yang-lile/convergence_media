import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'expose_response.freezed.dart';
part 'expose_response.g.dart';

@freezed
class ExposeResponse with _$ExposeResponse {
  const factory ExposeResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _ExposeResponse;

  factory ExposeResponse.fromJson(Map<String, dynamic> json) =>
      _$ExposeResponseFromJson(json);
}
