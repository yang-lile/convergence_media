import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'user_add_new_goods_response.freezed.dart';
part 'user_add_new_goods_response.g.dart';

@freezed
class UserAddNewGoodsResponse with _$UserAddNewGoodsResponse {
  const factory UserAddNewGoodsResponse({
    @JsonKey(name: "code") required int code,
    @JsonKey(name: "msg") required String msg,
    @JsonKey(name: "time") required int time,
    @JsonKey(name: "data") required List<dynamic> data,
  }) = _UserAddNewGoodsResponse;

  factory UserAddNewGoodsResponse.fromJson(Map<String, dynamic> json) =>
      _$UserAddNewGoodsResponseFromJson(json);
}
