import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'my_edit_response.freezed.dart';
part 'my_edit_response.g.dart';

@freezed
class MyEditResponse with _$MyEditResponse {
  const factory MyEditResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _MyEditResponse;

  factory MyEditResponse.fromJson(Map<String, dynamic> json) =>
      _$MyEditResponseFromJson(json);
}
