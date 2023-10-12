import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_request.g.dart';
part 'search_request.freezed.dart';

@freezed
class SearchRequest with _$SearchRequest {
  const factory SearchRequest({
    @JsonKey(name:'k') required String keyWord,
    @JsonKey(name:'sort') required String sort,
    @JsonKey(name:'pg') required String page,
  }) = _SearchRequest;

  factory SearchRequest.fromJson(Map<String, dynamic> json) =>
      _$SearchRequestFromJson(json);
}
