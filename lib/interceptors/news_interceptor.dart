import 'dart:io';

import 'package:convergence_media/features/api/apis/news_csavs_api.dart';
import 'package:convergence_media/features/config/errors/net_work_errors.dart';
import 'package:convergence_media/features/config/logger/logger.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:dio/dio.dart';

/// {@template news_interceptor}
/// 圈子的网络请求拦截器
/// {@endtemplate}
class NewsInterceptor extends Interceptor {
  /// {@macro news_interceptor}
  NewsInterceptor({
    required TokenRepository tokenRepository,
    required NewsCsavsApi newsCsavsApi,
  })  : _tokenRepository = tokenRepository,
        _newsCsavsApi = newsCsavsApi;

  final NewsCsavsApi _newsCsavsApi;
  final TokenRepository _tokenRepository;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == HttpStatus.unauthorized) {
      // 尝试主 token 刷新后重试
      final mainToken = _tokenRepository.getNewsToken();
      try {
        final loginResponse = await _newsCsavsApi.postLoginMobile(mainToken!);
        _newsCsavsApi.postLoginMobile(loginResponse.d!.token);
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
