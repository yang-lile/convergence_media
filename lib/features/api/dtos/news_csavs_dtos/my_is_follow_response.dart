import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'my_is_follow_response.freezed.dart';
part 'my_is_follow_response.g.dart';

@freezed
class MyIsFollowResponse with _$MyIsFollowResponse {
  const factory MyIsFollowResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _MyIsFollowResponse;

  factory MyIsFollowResponse.fromJson(Map<String, dynamic> json) =>
      _$MyIsFollowResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "is_follow") required int isFollow,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}
