import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'get_goods_list_response.freezed.dart';
part 'get_goods_list_response.g.dart';

@freezed
class GetGoodsListResponse with _$GetGoodsListResponse {
  const factory GetGoodsListResponse({
    @JsonKey(name: "code") int? code,
    @JsonKey(name: "msg") String? msg,
    @JsonKey(name: "time") int? time,
    @JsonKey(name: "data") Data? data,
  }) = _GetGoodsListResponse;

  factory GetGoodsListResponse.fromJson(Map<String, dynamic> json) =>
      _$GetGoodsListResponseFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "per_page") int? perPage,
    @JsonKey(name: "current_page") int? currentPage,
    @JsonKey(name: "last_page") int? lastPage,
    @JsonKey(name: "data") List<Datum>? data,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class Datum with _$Datum {
  const factory Datum({
    @JsonKey(name: "label") List<dynamic>? label,
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "images") List<String>? images,
    @JsonKey(name: "lat") String? lat,
    @JsonKey(name: "lng") String? lng,
    @JsonKey(name: "title") String? title,
    @JsonKey(name: "user_id") int? userId,
    @JsonKey(name: "content") String? content,
    @JsonKey(name: "type") int? type,
    @JsonKey(name: "cate_id") int? cateId,
    @JsonKey(name: "collectionCount") int? collectionCount,
    @JsonKey(name: "commentCount") int? commentCount,
    @JsonKey(name: "likeCount") int? likeCount,
    @JsonKey(name: "is_tuijian") int? isTuijian,
    @JsonKey(name: "tags_ids") String? tagsIds,
    @JsonKey(name: "is_like") bool? isLike,
    @JsonKey(name: "user") User? user,
  }) = _Datum;

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "nickname") String? nickname,
    @JsonKey(name: "avatar") String? avatar,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
