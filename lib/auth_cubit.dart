import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_repository.dart';

enum AuthStatus { initial, authenticated, unauthenticated, loading, error }

class AuthState {
  final AuthStatus status;
  final String? token;
  final String? errorMessage;

  AuthState({required this.status, this.token, this.errorMessage});

  factory AuthState.initial() => AuthState(status: AuthStatus.initial);
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit(this._repository) : super(AuthState.initial()) {
    checkAuth();
  }

  Future<void> checkAuth() async {
    final token = await _repository.getToken();
    if (token != null) {
      emit(AuthState(status: AuthStatus.authenticated, token: token));
    } else {
      emit(AuthState(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> login(String email, String password) async {
    emit(AuthState(status: AuthStatus.loading));
    try {
      final token = await _repository.login(email, password);
      if (token != null) {
        emit(AuthState(status: AuthStatus.authenticated, token: token));
      } else {
        emit(AuthState(status: AuthStatus.error, errorMessage: 'Login failed'));
      }
    } catch (e) {
      emit(AuthState(status: AuthStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(AuthState(status: AuthStatus.unauthenticated));
  }
}
