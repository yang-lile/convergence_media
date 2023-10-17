import 'package:freezed_annotation/freezed_annotation.dart';

part 'goods_list_model.freezed.dart';

@freezed
class GoodsListModel with _$GoodsListModel {
  const factory GoodsListModel({
    int? id,
    String? headPic,
    String? title,
    UserModel? userModel,
  }) = _GoodsListModel;
}

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    int? id,
    String? nickname,
    String? avatar,
  }) = _UserModel;
}
