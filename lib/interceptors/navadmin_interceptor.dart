import 'dart:io';

import 'package:convergence_media/features/config/errors/login_errors.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'navadmin_interceptor.g.dart';

@riverpod
NavadminInterceptor navadminIntercepter(NavadminIntercepterRef ref) =>
    NavadminInterceptor();

/// 统一登录认证的拦截器
class NavadminInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == HttpStatus.unauthorized) {
      // 交给外部捕获跳转登录处理，拦截器不参与路由跳转
      throw AuthException.unauthorized();
    } else {
      // 除此以外的错误，继续抛出
      super.onError(err, handler);
    }
  }
}
