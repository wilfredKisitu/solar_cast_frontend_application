// Auth Provider
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solarcast_frontend/services/auth_service.dart';

class AuthNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>?>> {
  AuthNotifier() : super(const AsyncValue.data(null));
  final AuthService _authService = AuthService();

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final result = await _authService.login(email, password);
      if (result != null) {
        state = AsyncValue.data(result);
      } else {
        throw Exception('Invalid Email or Password');
      }
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

final authProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<Map<String, dynamic>?>>((
      ref,
    ) {
      return AuthNotifier();
    });
