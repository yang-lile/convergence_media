import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'user_follow_user_response.freezed.dart';
part 'user_follow_user_response.g.dart';

@freezed
class UserFollowUserResponse with _$UserFollowUserResponse {
  const factory UserFollowUserResponse({
    @JsonKey(name: "code") required int code,
    @JsonKey(name: "msg") required String msg,
    @JsonKey(name: "time") required int time,
    @JsonKey(name: "data") required bool data,
  }) = _UserFollowUserResponse;

  factory UserFollowUserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserFollowUserResponseFromJson(json);
}
