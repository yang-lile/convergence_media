import 'package:freezed_annotation/freezed_annotation.dart';

part 'login.freezed.dart';

/// {@template login}
/// 登录实例
/// {@endtemplate}
@freezed
class Login with _$Login {
  /// {@macro login}
  const factory Login({
    String? phone,
    String? verificationCode,
  }) = _Login;
}
