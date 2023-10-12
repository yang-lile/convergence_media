import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'my_invitation_response.freezed.dart';
part 'my_invitation_response.g.dart';

@freezed
class MyInvitationResponse with _$MyInvitationResponse {
  const factory MyInvitationResponse({
    @JsonKey(name: "c") required int c,
    @JsonKey(name: "m") required String m,
  }) = _MyInvitationResponse;

  factory MyInvitationResponse.fromJson(Map<String, dynamic> json) =>
      _$MyInvitationResponseFromJson(json);
}
