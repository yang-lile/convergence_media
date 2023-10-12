import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'my_get_my_follow_count_response.freezed.dart';
part 'my_get_my_follow_count_response.g.dart';

@freezed
class MyGetMyFollowCountResponse with _$MyGetMyFollowCountResponse {
  const factory MyGetMyFollowCountResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _MyGetMyFollowCountResponse;

  factory MyGetMyFollowCountResponse.fromJson(Map<String, dynamic> json) =>
      _$MyGetMyFollowCountResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "followCount") required int followCount,
    @JsonKey(name: "fansCount") required int fansCount,
    @JsonKey(name: "like") required int like,
    @JsonKey(name: "fav_count") required String favCount,
    @JsonKey(name: "credit") required String credit,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}
