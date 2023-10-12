import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'comment_more_response.freezed.dart';
part 'comment_more_response.g.dart';

@freezed
class CommentMoreResponse with _$CommentMoreResponse {
  const factory CommentMoreResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _CommentMoreResponse;

  factory CommentMoreResponse.fromJson(Map<String, dynamic> json) =>
      _$CommentMoreResponseFromJson(json);
}
