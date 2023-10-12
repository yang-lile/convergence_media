import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_request.g.dart';
part 'article_request.freezed.dart';

@freezed
class ArticleRequest with _$ArticleRequest {
  const factory ArticleRequest({
    required String token,
    required String title,
    required String content,
    required String author,
  }) = _ArticleRequest;

  factory ArticleRequest.fromJson(Map<String, dynamic> json) =>
      _$ArticleRequestFromJson(json);
}
