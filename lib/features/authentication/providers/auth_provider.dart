import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/auth_session.dart';
import '../repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

class AuthNotifier extends StateNotifier<AuthSession?> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(null) {
    checkSession();
  }

  void checkSession() {
    final session = _repository.getActiveSession();
    state = session;
  }

  Future<bool> login(String email, String password, bool rememberMe) async {
    final session = await _repository.login(email, password, rememberMe);
    if (session != null) {
      state = session;
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    await _repository.logout();
    state = null;
  }

  bool get isAuthenticated => state != null;
  bool get rememberMe => _repository.getRememberMe();
  String get savedEmail => _repository.getSavedEmail();
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthSession?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthNotifier(repo);
});
