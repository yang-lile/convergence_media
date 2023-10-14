import 'dart:io';

import 'package:convergence_media/features/api/apis/circle_csavs_api.dart';
import 'package:convergence_media/features/app/repository/app_config_repository.dart';
import 'package:convergence_media/features/config/errors/login_errors.dart';
import 'package:convergence_media/features/config/logger/logger.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:convergence_media/navigator/app_router.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'circle_interceptor.g.dart';

@riverpod
CircleInterceptor circleInterceptpr(CircleInterceptprRef ref) =>
    CircleInterceptor(
      circleCsavsApi: ref.watch(circleCsavsApiProvider),
      tokenRepository: ref.watch(tokenRepositoryProvider),
      appConfigRepository: ref.watch(appConfigRepositoryProvider),
    );

/// {@template post_interceptor}
/// 圈子的网络请求拦截器
/// {@endtemplate}
class CircleInterceptor extends Interceptor {
  /// {@macro post_interceptor}
  CircleInterceptor({
    required AppConfigRepository appConfigRepository,
    required TokenRepository tokenRepository,
    required CircleCsavsApi circleCsavsApi,
  })  : _appConfigRepository = appConfigRepository,
        _tokenRepository = tokenRepository,
        _circleCsavsApi = circleCsavsApi;

  final CircleCsavsApi _circleCsavsApi;
  final TokenRepository _tokenRepository;
  final AppConfigRepository _appConfigRepository;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == HttpStatus.unauthorized) {
      // 尝试主 token 刷新后重试
      final currentHashId = _appConfigRepository.getCurrentHashId();
      if (currentHashId == null) {
        throw AuthException.withoutToken();
      }
      final mainToken = await _tokenRepository.getMainToken(currentHashId);
      if (mainToken == null) {
        throw AuthException.withoutToken();
      }

      try {
        final loginResponse =
            await _circleCsavsApi.postLoginTokenLogin(mainToken);
        await _tokenRepository.putCircleToken(
          currentHashId,
          loginResponse.data.loginToken,
        );
      } on AuthException catch (e) {
        logger.e(e);
      } catch (e) {
        logger.e(e);
      }
    }
    super.onError(err, handler);
  }
}
