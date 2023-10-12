import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'content_comment_response.freezed.dart';
part 'content_comment_response.g.dart';

@freezed
class ContentCommentResponse with _$ContentCommentResponse {
  const factory ContentCommentResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _ContentCommentResponse;

  factory ContentCommentResponse.fromJson(Map<String, dynamic> json) =>
      _$ContentCommentResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "comment_id") required int commentId,
    @JsonKey(name: "comment_count") required int commentCount,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}
