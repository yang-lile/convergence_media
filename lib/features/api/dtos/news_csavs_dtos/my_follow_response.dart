import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'my_follow_response.freezed.dart';
part 'my_follow_response.g.dart';

@freezed
class MyFollowResponse with _$MyFollowResponse {
  const factory MyFollowResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
    @JsonKey(name: "d") required D d,
  }) = _MyFollowResponse;

  factory MyFollowResponse.fromJson(Map<String, dynamic> json) =>
      _$MyFollowResponseFromJson(json);
}

@freezed
class D with _$D {
  const factory D({
    @JsonKey(name: "isFollow") required int isFollow,
  }) = _D;

  factory D.fromJson(Map<String, dynamic> json) => _$DFromJson(json);
}
