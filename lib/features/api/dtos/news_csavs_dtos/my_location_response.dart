import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'my_location_response.freezed.dart';
part 'my_location_response.g.dart';

@freezed
class MyLocationResponse with _$MyLocationResponse {
  const factory MyLocationResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _MyLocationResponse;

  factory MyLocationResponse.fromJson(Map<String, dynamic> json) =>
      _$MyLocationResponseFromJson(json);
}
