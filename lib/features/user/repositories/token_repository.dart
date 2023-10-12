import 'package:convergence_media/di/di.dart';
import 'package:convergence_media/features/config/constants/database_fields.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'token_repository.g.dart';

@riverpod
TokenRepository tokenRepository(TokenRepositoryRef ref) {
  return TokenRepository(sp: ref.watch(sharedPreferenceProvider));
}

/// {@template token_repository}
/// 管理所有的token值
/// {@endtemplate}
class TokenRepository {
  /// {@macro token_repository}
  TokenRepository({
    required SharedPreferences sp,
  }) : _sp = sp;

  final SharedPreferences _sp;

  /// 获取统一认证登录的 token，空为不存在
  String? getMainToken() => _sp.getString(DatabaseFields.mainToken);

  /// 设置统一认证登录的 token
  Future<bool> setMainToken(String token) =>
      _sp.setString(DatabaseFields.mainToken, token);

  /// 获取圈子的 token，空为不存在
  String? getPostToken() => _sp.getString(DatabaseFields.postToken);

  /// 设置圈子的 token
  Future<bool> setPostToken(String token) =>
      _sp.setString(DatabaseFields.postToken, token);

  /// 获取新闻的 token，空为不存在
  String? getNewsToken() => _sp.getString(DatabaseFields.newsToken);

  /// 设置新闻的 token
  Future<bool> setNewsToken(String token) =>
      _sp.setString(DatabaseFields.newsToken, token);
}
