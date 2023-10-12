import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'user_up_img_response.freezed.dart';
part 'user_up_img_response.g.dart';

@freezed
class UserUpImgResponse with _$UserUpImgResponse {
  const factory UserUpImgResponse({
    @JsonKey(name: "code") required int code,
    @JsonKey(name: "msg") required String msg,
    @JsonKey(name: "time") required int time,
    @JsonKey(name: "data") required Data data,
  }) = _UserUpImgResponse;

  factory UserUpImgResponse.fromJson(Map<String, dynamic> json) =>
      _$UserUpImgResponseFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    @JsonKey(name: "code") required int code,
    @JsonKey(name: "file") required String file,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}
