import 'package:isar/isar.dart';

part 'user_info_model.g.dart';

/// {@template user_info}
/// 用户信息
/// {@endtemplate}
@Collection()
class UserInfoModel {
  /// 标识数据库的唯一 id
  Id id = Isar.autoIncrement;

  String? username;
  String? nickname;
  String? mobile;
  String? avatar;
  int? score;
  String? token;
  int? userId;
  int? createtime;
  int? expiretime;
  int? expiresIn;
}
