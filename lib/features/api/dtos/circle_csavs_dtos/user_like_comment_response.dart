import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'user_like_comment_response.freezed.dart';
part 'user_like_comment_response.g.dart';

@freezed
class UserLikeCommentResponse with _$UserLikeCommentResponse {
  const factory UserLikeCommentResponse({
    @JsonKey(name: "code") required int code,
    @JsonKey(name: "msg") required String msg,
    @JsonKey(name: "time") required int time,
    @JsonKey(name: "data") required bool data,
  }) = _UserLikeCommentResponse;

  factory UserLikeCommentResponse.fromJson(Map<String, dynamic> json) =>
      _$UserLikeCommentResponseFromJson(json);
}
