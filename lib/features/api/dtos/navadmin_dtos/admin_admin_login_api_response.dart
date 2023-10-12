import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'admin_admin_login_api_response.freezed.dart';
part 'admin_admin_login_api_response.g.dart';

@freezed
class AdminAdminLoginApiResponse with _$AdminAdminLoginApiResponse {
  const factory AdminAdminLoginApiResponse({
    @JsonKey(name: "code") required int code,
    @JsonKey(name: "msg") required String msg,
    @JsonKey(name: "time") required String time,
    @JsonKey(name: "data") required dynamic data,
  }) = _AdminAdminLoginApiResponse;

  factory AdminAdminLoginApiResponse.fromJson(Map<String, dynamic> json) =>
      _$AdminAdminLoginApiResponseFromJson(json);
}
