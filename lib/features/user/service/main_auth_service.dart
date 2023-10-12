import 'dart:async';

import 'package:convergence_media/features/api/apis/navadmin_api.dart';
import 'package:convergence_media/features/user/entities/user_info_model.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:convergence_media/features/user/repositories/user_info_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_auth_service.g.dart';

@riverpod
MainAuthService mainAuthService(MainAuthServiceRef ref) {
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
  Future<void> getVerificationCode(String phone) async {
    if (phone.length != 11) {
      throw Exception('手机号长度不对');
    }
    await _navadminApi.postSmsSend(phone);
  }

  /// 登录
  Future<void> login(String phone, String verificationCode) async {
    // 卫语句
    if (phone.length != 11) {
      throw Exception('手机号码长度不对');
    }

    // 发送登录
    final userMobileloginResponse =
        await _navadminApi.postUserMobilelogin(phone, verificationCode);

    // 异常处理
    if (userMobileloginResponse.code != 1) {
      if (kDebugMode) {
        print(userMobileloginResponse);
      }
      throw Exception('登录失败');
    }

    // 获取用户信息
    final userinfo = userMobileloginResponse.data!.userinfo;
    // 缓存 token
    await _tokenRepository.setMainToken(userinfo.token);

    // 保存用户信息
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
    return;
  }
}
