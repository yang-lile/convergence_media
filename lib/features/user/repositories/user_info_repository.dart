import 'package:convergence_media/di/di.dart';
import 'package:convergence_media/features/api/dtos/local/user_info_model.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_info_repository.g.dart';

@riverpod
UserInfoRepository userInfoRepository(UserInfoRepositoryRef ref) {
  return UserInfoRepository(userInfoIsar: ref.watch(appIsarProvider));
}

/// {@template user_info_repository}
/// 存储用户信息
/// {@endtemplate}
class UserInfoRepository {
  /// {@macro user_info_repository}
  const UserInfoRepository({required Isar userInfoIsar})
      : _userInfoIsar = userInfoIsar;

  final Isar _userInfoIsar;

  /// 保存用户信息
  Future<Id> saveUserInfo(UserInfoModel userInfo) {
    return _userInfoIsar.writeTxn(
      () => _userInfoIsar.userInfoModels.put(userInfo),
    );
  }

  /// 新建用户信息
  Future<Id> createUserInfo(UserInfoModel userInfo) {
    userInfo.id = userInfo.userId!;
    return saveUserInfo(userInfo);
  }

  /// 读取用户信息
  Future<UserInfoModel?> readUserInfo() {
    return _userInfoIsar.writeTxn(
      () => _userInfoIsar.userInfoModels.get(0),
    );
  }
}
