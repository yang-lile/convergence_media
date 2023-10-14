import 'dart:async';

import 'package:convergence_media/features/api/apis/navadmin_api.dart';
import 'package:convergence_media/features/app/repository/app_config_repository.dart';
import 'package:convergence_media/features/config/errors/login_errors.dart';
import 'package:convergence_media/features/user/entities/nav_user_model.dart';
import 'package:convergence_media/features/user/repositories/nav_user_repository.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'main_auth_service.g.dart';

@riverpod
MainAuthService mainAuthService(MainAuthServiceRef ref) {
  return MainAuthService(
    navUserRepository: ref.watch(navUserRepositoryProvider),
    navadminApi: ref.watch(navadminApiProvider),
    tokenRepository: ref.watch(tokenRepositoryProvider),
    appConfigRepository: ref.watch(appConfigRepositoryProvider),
  );
}

/// {@template main_auth_repository}
/// 统一认证登录服务
/// {@endtemplate}
class MainAuthService {
  /// {@macro main_auth_repository}
  MainAuthService({
    required AppConfigRepository appConfigRepository,
    required NavUserRepository navUserRepository,
    required NavadminApi navadminApi,
    required TokenRepository tokenRepository,
  })  : _appConfigRepository = appConfigRepository,
        _navUserRepository = navUserRepository,
        _navadminApi = navadminApi,
        _tokenRepository = tokenRepository;

  final TokenRepository _tokenRepository;
  final NavadminApi _navadminApi;
  final NavUserRepository _navUserRepository;
  final AppConfigRepository _appConfigRepository;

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
    if (verificationCode.length != 4) {
      throw Exception('验证码有误');
    }

    // 发送登录
    final userMobileloginResponse =
        await _navadminApi.postUserMobilelogin(phone, verificationCode);

    // 异常处理
    if (userMobileloginResponse.code != 1) {
      if (kDebugMode) {
        print(userMobileloginResponse);
      }
      throw AuthException.requestError(error: userMobileloginResponse.msg);
    }

    // 获取用户信息
    final userinfo = userMobileloginResponse.data!.userinfo;

    // 配置当前用户的手机号
    await _appConfigRepository.putPhoneNumber(phone);
    // 拿到全局唯一 id，一定存在，标记为!
    final currentHashId = _appConfigRepository.getCurrentHashId()!;

    // 对于新登录的，需要使用手机号初始化 token 仓库
    await _tokenRepository.initTokenModel(phone);
    // 存储 token
    await _tokenRepository.putMainToken(
      currentHashId,
      userinfo.token,
    );

    // 缓存 nav 中获取到的用户信息
    final navUserModel = NavUserModel(
      mobile: userinfo.mobile,
      username: userinfo.username,
      nickname: userinfo.nickname,
      avatar: userinfo.avatar,
      score: userinfo.score,
      token: userinfo.token,
      userId: userinfo.userId,
      createtime: userinfo.createtime,
      expiretime: userinfo.expiretime,
      expiresIn: userinfo.expiresIn,
    );
    await _navUserRepository.saveNavUser(navUserModel);
  }

  Future<bool> isLogin() async {
    final currentHashId = _appConfigRepository.getCurrentHashId();
    if (currentHashId == null) {
      return false;
    }
    final mainToken = await _tokenRepository.getMainToken(currentHashId);
    return mainToken != null;
  }
}
