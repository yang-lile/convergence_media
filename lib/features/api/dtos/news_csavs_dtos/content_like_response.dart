import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'content_like_response.freezed.dart';
part 'content_like_response.g.dart';

@freezed
class ContentLikeResponse with _$ContentLikeResponse {
  const factory ContentLikeResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _ContentLikeResponse;

  factory ContentLikeResponse.fromJson(Map<String, dynamic> json) =>
      _$ContentLikeResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "isLike") required int isLike,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}
