import 'dart:async';

import 'package:convergence_media/features/api/apis/navadmin_api.dart';
import 'package:convergence_media/features/api/dtos/local/user_info_model.dart';
import 'package:convergence_media/features/user/entities/login.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:convergence_media/features/user/repositories/user_info_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_auth_service.g.dart';

@riverpod
MainAuthService mainAuthServie(MainAuthServieRef ref) {
  return MainAuthService(
    userInfoRepository: ref.watch(userInfoRepositoryProvider),
    navadminApi: ref.watch(navadminApiProvider),
    tokenRepository: ref.watch(tokenRepositoryProvider),
  );
}

/// {@template main_auth_repository}
/// 统一认证登录服务
/// {@endtemplate}
class MainAuthService {
  /// {@macro main_auth_repository}
  MainAuthService({
    required UserInfoRepository userInfoRepository,
    required NavadminApi navadminApi,
    required TokenRepository tokenRepository,
  })  : _userInfoRepository = userInfoRepository,
        _navadminApi = navadminApi,
        _tokenRepository = tokenRepository;

  final TokenRepository _tokenRepository;
  final NavadminApi _navadminApi;
  final UserInfoRepository _userInfoRepository;

  /// 获取验证码
  Future<Login> getVerificationCode(Login login) async {
    if (login.phone == null) return login;

    await _navadminApi.postSmsSend(login.phone!);

    return Login(phone: login.phone, verificationCode: '');
  }

  /// 登录
  Future<UserInfoModel> login(Login login) async {
    final phone = login.phone;
    final verificationCode = login.verificationCode;
    // 卫语句
    if (null == phone || phone.length != 11 || verificationCode == null) {
      throw Exception('格式错误$login');
    }

    // 发送登录
    final userMobileloginResponse =
        await _navadminApi.postUserMobilelogin(phone, verificationCode);
    // 异常处理
    if (userMobileloginResponse.code != 1) {
      if (kDebugMode) {
        print(userMobileloginResponse);
      }
      // TODO(lilua): 外部依赖混入
      // await EasyLoading.showToast('登录失败');
      throw Exception('状态值有误');
    }

    // 获取用户信息
    final userinfo = userMobileloginResponse.data!.userinfo;
    // 缓存 token
    await _tokenRepository.setMainToken(userinfo.token);

    // 返回实例对象
    final userInfoEntity = UserInfoModel()
      ..username = userinfo.username
      ..nickname = userinfo.nickname
      ..mobile = userinfo.mobile
      ..avatar = userinfo.avatar
      ..score = userinfo.score
      ..token = userinfo.token
      ..userId = userinfo.userId
      ..createtime = userinfo.createtime
      ..expiretime = userinfo.expiretime
      ..expiresIn = userinfo.expiresIn;
    await _userInfoRepository.saveUserInfo(userInfoEntity);

    return userInfoEntity;
  }
}
