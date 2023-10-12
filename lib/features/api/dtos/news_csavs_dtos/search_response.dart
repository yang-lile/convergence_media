import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'search_response.freezed.dart';
part 'search_response.g.dart';

@freezed
class SearchResponse with _$SearchResponse {
  const factory SearchResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _SearchResponse;

  factory SearchResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "total") required int total,
    @JsonKey(name: "list") required List<ListElement> list,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}

@freezed
class ListElement with _$ListElement {
  const factory ListElement({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "title") required String title,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "thumb") required String thumb,
    @JsonKey(name: "time") required String time,
    @JsonKey(name: "source") required String source,
    @JsonKey(name: "mode") required int mode,
    @JsonKey(name: "images") List<Image>? images,
  }) = _ListElement;

  factory ListElement.fromJson(Map<String, dynamic> json) =>
      _$ListElementFromJson(json);
}

@freezed
class Image with _$Image {
  const factory Image({
    @JsonKey(name: "url") required String url,
    @JsonKey(name: "desc") required String desc,
  }) = _Image;

  factory Image.fromJson(Map<String, dynamic> json) => _$ImageFromJson(json);
}
