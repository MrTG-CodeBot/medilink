import 'package:freezed_annotation/freezed_annotation.dart';
import 'doctor.dart';

part 'auth_session.freezed.dart';
part 'auth_session.g.dart';

@freezed
class AuthSession with _$AuthSession {
  const factory AuthSession({
    required Doctor doctor,
    required String token,
    required bool rememberMe,
    required DateTime loginTime,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, dynamic> json) => _$AuthSessionFromJson(json);
}
