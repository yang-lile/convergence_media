import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/features/user/service/main_auth_service.dart';
import 'package:convergence_media/navigator/app_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_guard.g.dart';

@riverpod
AuthGuard authGuard(AuthGuardRef ref) {
  return AuthGuard(mainAuthService: ref.watch(mainAuthServiceProvider));
}

class AuthGuard extends AutoRouteGuard {
  const AuthGuard({required MainAuthService mainAuthService})
      : _mainAuthService = mainAuthService;

  final MainAuthService _mainAuthService;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    final isLogin = await _mainAuthService.isLogin();
    if (!isLogin) {
      // 如果没有登录就拦下来跳转到登录页
      await router.navigate(const LoginRoute());
    } else {
      // 否则允许继续访问个人页
      resolver.next(isLogin);
    }
  }
}
