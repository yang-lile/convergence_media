import 'package:isar/isar.dart';

part 'user_info_model.g.dart';

/// {@template user_info}
/// 用户信息
/// {@endtemplate}
@Collection()
class UserInfoModel {
  /// 标识数据库的唯一 id
  Id id = Isar.autoIncrement;

  /// 用户名
  String? username;

  /// 用户昵称
  String? nickname;

  /// 手机号
  String? mobile;

  /// 头像base64
  String? avatar;
  /// 积分？
  // TODO(lilua): 这是个什么东西
  int? score;

  /// 用户 token
  String? token;

  /// 用户 id
  int? userId;

  /// 创建时间
  int? createtime;

  /// 过期时间
  int? expiretime;

  /// TODO(lilua): 这是个什么东西x2
  int? expiresIn;
}
