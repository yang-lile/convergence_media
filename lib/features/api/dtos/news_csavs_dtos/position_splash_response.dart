import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'position_splash_response.freezed.dart';
part 'position_splash_response.g.dart';

@freezed
class PositionSplashResponse with _$PositionSplashResponse {
  const factory PositionSplashResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required List<D> d,
  }) = _PositionSplashResponse;

  factory PositionSplashResponse.fromJson(Map<String, dynamic> json) =>
      _$PositionSplashResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "mode") required int mode,
    @JsonKey(name: "title") required String title,
    @JsonKey(name: "description") required String description,
    @JsonKey(name: "style") required dynamic style,
    @JsonKey(name: "author") required Author? author,
    @JsonKey(name: "source") required String source,
    @JsonKey(name: "comment_count") required String commentCount,
    @JsonKey(name: "thumb") required String thumb,
    @JsonKey(name: "time") required String time,
    @JsonKey(name: "sort") required String sort,
    @JsonKey(name: "url") required String url,
    @JsonKey(name: "images") List<Image>? images,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}

enum Author {
  @JsonValue("[\"杨成耀\"]")
  EMPTY
}

final authorValues = EnumValues({"[\"杨成耀\"]": Author.EMPTY});

@freezed
class Image with _$Image {
  const factory Image({
    @JsonKey(name: "url") required String url,
    @JsonKey(name: "desc") required String desc,
  }) = _Image;

  factory Image.fromJson(Map<String, dynamic> json) => _$ImageFromJson(json);
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
