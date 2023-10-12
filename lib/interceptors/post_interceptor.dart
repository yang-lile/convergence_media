import 'dart:io';

import 'package:convergence_media/features/api/apis/post_csavs_api.dart';
import 'package:convergence_media/features/config/errors/net_work_errors.dart';
import 'package:convergence_media/features/config/logger/logger.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:dio/dio.dart';

/// {@template post_interceptor}
/// 圈子的网络请求拦截器
/// {@endtemplate}
class PostInterceptor extends Interceptor {
  /// {@macro post_interceptor}
  PostInterceptor({
    required TokenRepository tokenRepository,
    required PostCsavsApi postCsavsApi,
  })  : _tokenRepository = tokenRepository,
        _postCsavsApi = postCsavsApi;

  final PostCsavsApi _postCsavsApi;
  final TokenRepository _tokenRepository;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == HttpStatus.unauthorized) {
      // 尝试主 token 刷新后重试
      final mainToken = _tokenRepository.getMainToken();
      try {
        final loginResponse =
            await _postCsavsApi.postLoginTokenLogin(mainToken!);
        _postCsavsApi.postLoginTokenLogin(loginResponse.data.loginToken);
      } on DioException catch (e) {
        logger.d('post拦截器:$e');
        throw NotLoginException();
      } catch (e) {
        logger.e(e);
      }
    }
    super.onError(err, handler);
  }
}
