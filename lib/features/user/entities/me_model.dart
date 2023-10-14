import 'package:freezed_annotation/freezed_annotation.dart';

part 'me_model.freezed.dart';

@freezed
class MeModel with _$MeModel {
  const factory MeModel({
    required String avatar,
    required String nickname,
    required int score,
    required int lv,
    required String describe,
    required String city,

    /// 性别
    required int sex,

    /// 点赞
    required int like,

    /// 收藏
    required int collect,

    /// 关注
    required int follow,

    /// 粉丝数
    required int fans,
  }) = _MeModel;
}
