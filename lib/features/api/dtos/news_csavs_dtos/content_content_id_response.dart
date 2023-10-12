import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'content_content_id_response.freezed.dart';
part 'content_content_id_response.g.dart';

@freezed
class ContentContentIdResponse with _$ContentContentIdResponse {
  const factory ContentContentIdResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _ContentContentIdResponse;

  factory ContentContentIdResponse.fromJson(Map<String, dynamic> json) =>
      _$ContentContentIdResponseFromJson(json);
}
