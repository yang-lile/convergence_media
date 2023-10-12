import 'package:convergence_media/features/api/apis/post_csavs_api.dart';
import 'package:convergence_media/features/config/errors/net_work_errors.dart';
import 'package:convergence_media/features/user/repositories/token_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_auth_service.g.dart';

@riverpod
PostAuthService postAuthService(PostAuthServiceRef ref) {
  return PostAuthService(
    postCsavsApi: ref.watch(postCsavsApiProvider),
    tokenRepository: ref.watch(tokenRepositoryProvider),
  );
}

/// {@template post_auth_service}
/// 圈子鉴权服务
/// {@endtemplate}
class PostAuthService {
  /// {@macro post_auth_service}
  PostAuthService({
    required PostCsavsApi postCsavsApi,
    required TokenRepository tokenRepository,
  })  : _postCsavsApi = postCsavsApi,
        _tokenRepository = tokenRepository;

  final TokenRepository _tokenRepository;
  final PostCsavsApi _postCsavsApi;

  /// 圈子的登录，返回布尔值标识是否成功，抛出 NotLoginException 跳转登录
  Future<bool> login() async {
    final mainToken = _tokenRepository.getMainToken();
    if (mainToken == null) {
      throw NotLoginException();
    }
    final loginResponse = await _postCsavsApi.postLoginTokenLogin(mainToken);
    return _tokenRepository.setPostToken(loginResponse.data.loginToken);
  }
}
