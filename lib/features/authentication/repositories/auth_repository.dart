import '../../../core/config/dependency_injection.dart';
import '../../../core/services/hive_service.dart';
import '../../../core/constants/app_constants.dart';
import '../models/auth_session.dart';
import '../models/doctor.dart';

class AuthRepository {
  final HiveService _hiveService = getIt<HiveService>();

  AuthSession? getActiveSession() {
    final sessionMap = _hiveService.getAuthSession();
    if (sessionMap == null) return null;
    try {
      return AuthSession.fromJson(sessionMap);
    } catch (_) {
      return null;
    }
  }

  Future<AuthSession?> login(String email, String password, bool rememberMe) async {
    // Simulate networking delay
    await Future.delayed(const Duration(milliseconds: 1200));

    if (email.trim().toLowerCase() == AppConstants.mockEmail && password == AppConstants.mockPassword) {
      final doctor = Doctor(
        name: 'Dr. John Carter',
        email: AppConstants.mockEmail,
        avatarUrl: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=150',
        specialization: 'Cardiologist',
      );

      final session = AuthSession(
        doctor: doctor,
        token: 'mock_jwt_token_${DateTime.now().millisecondsSinceEpoch}',
        rememberMe: rememberMe,
        loginTime: DateTime.now(),
      );

      // Save session and remember-me config
      await _hiveService.saveAuthSession(session.toJson());
      await _hiveService.saveRememberMe(rememberMe);
      if (rememberMe) {
        await _hiveService.saveSavedEmail(email);
      } else {
        await _hiveService.saveSavedEmail('');
      }

      return session;
    }
    return null;
  }

  Future<void> logout() async {
    await _hiveService.deleteAuthSession();
    // Do not clear rememberMe preference unless explicitly requested, but clear the session
  }

  bool getRememberMe() => _hiveService.getRememberMe();
  String getSavedEmail() => _hiveService.getSavedEmail();
  Future<void> saveRememberMe(bool value) => _hiveService.saveRememberMe(value);
}
