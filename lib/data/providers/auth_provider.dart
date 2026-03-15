import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/utils/shared_prefs.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider((ref) => AuthService());

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authServiceProvider));
});

class AuthState {
  final bool isLoading;
  final bool isLoggedIn;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.isLoggedIn = false,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(AuthState()) {
    checkLoginStatus();
  }

  void checkLoginStatus() {
    state = state.copyWith(isLoggedIn: SharedPrefs.isLoggedIn());
  }

  Future<bool> login(String username, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _authService.login(username, password);
      await SharedPrefs.saveToken(response.accessToken);
      await SharedPrefs.setLoggedIn(true);
      state = state.copyWith(isLoading: false, isLoggedIn: true);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> register({
    required String username,
    required String email,
    required String password,
    required String fullName,
    String? phone,
    String? address,
    DateTime? dateOfBirth,
    String? gender,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _authService.register(
        username: username,
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        address: address,
        dateOfBirth: dateOfBirth,
        gender: gender,
      );
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    await SharedPrefs.logout();
    state = state.copyWith(isLoggedIn: false);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  String? get userId => SharedPrefs.getUserId();
  String? get userName => SharedPrefs.getUserName();
  String? get userEmail => SharedPrefs.getUserEmail();
  String? get userFullName => SharedPrefs.getUserFullName();
  String? get userAvatar => SharedPrefs.getUserAvatar();
}
