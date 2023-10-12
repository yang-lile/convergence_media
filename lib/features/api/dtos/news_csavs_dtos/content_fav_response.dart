import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'content_fav_response.freezed.dart';
part 'content_fav_response.g.dart';

@freezed
class ContentFavResponse with _$ContentFavResponse {
  const factory ContentFavResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _ContentFavResponse;

  factory ContentFavResponse.fromJson(Map<String, dynamic> json) =>
      _$ContentFavResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "isfav") required int isfav,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}
