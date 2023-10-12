import 'dart:io';

import 'package:convergence_media/features/config/errors/net_work_errors.dart';
import 'package:dio/dio.dart';

/// 统一登录认证的拦截器
class NavadminInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == HttpStatus.unauthorized) {
      // 交给外部捕获跳转登录处理，拦截器不参与路由跳转
      throw NotLoginException();
    }
    // 除此以外的错误，继续抛出
    super.onError(err, handler);
  }
}
