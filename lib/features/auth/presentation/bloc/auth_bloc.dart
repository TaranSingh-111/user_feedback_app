import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/core/exception/auth_exception.dart';
import 'package:user_feedback_app/features/auth/domain/entities/user.dart';
import 'package:user_feedback_app/features/auth/domain/repo/auth_repo.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._authRepo, {required User? currentUser})
    : super(
        currentUser == null
            ? const AuthState.unauthenticated()
            : AuthState.authenticated(currentUser),
      ) {
    on<AuthLoginRequested>(_onLogin);
    on<AuthRegisterRequested>(_onRegister);
    on<AuthLogoutRequested>(_onLogout);
    on<AuthGoogleLoginRequested>(_onGoogleLogin);
  }

  final AuthRepo _authRepo;

  Future<void> _onLogin(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final user = await _authRepo.login(
        email: event.email,
        password: event.password,
      );

      if (user == null) {
        emit(
          const AuthState.unauthenticated(
            error: 'Login failed. Please try again.',
          ),
        );
        return;
      }

      emit(AuthState.authenticated(user));
    } on AuthException catch (ex) {
      emit(AuthState.unauthenticated(error: ex.message));
    }
  }

  Future<void> _onGoogleLogin(
    AuthGoogleLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final user = await _authRepo.loginWithGoogle();

      if (user == null) {
        emit(
          const AuthState.unauthenticated(
            error: 'Login with google failed. Please try again.',
          ),
        );
        return;
      }

      emit(AuthState.authenticated(user));
    } on AuthException catch (ex) {
      emit(AuthState.unauthenticated(error: ex.message));
    }
  }

  Future<void> _onRegister(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final user = await _authRepo.register(
        email: event.email,
        password: event.password,
        name: event.name,
      );

      if (user == null) {
        emit(
          const AuthState.unauthenticated(
            error: 'Login failed. Please try again.',
          ),
        );
        return;
      }

      emit(AuthState.authenticated(user));
    } on AuthException catch (ex) {
      emit(AuthState.unauthenticated(error: ex.message));
    }
  }

  Future<void> _onLogout(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      await _authRepo.logout();
    } finally {
      emit(const AuthState.unauthenticated());
    }
  }
}
