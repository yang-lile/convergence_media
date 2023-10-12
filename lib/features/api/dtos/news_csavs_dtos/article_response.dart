import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'article_response.freezed.dart';
part 'article_response.g.dart';

@freezed
class ArticleResponse with _$ArticleResponse {
  const factory ArticleResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _ArticleResponse;

  factory ArticleResponse.fromJson(Map<String, dynamic> json) =>
      _$ArticleResponseFromJson(json);
}
