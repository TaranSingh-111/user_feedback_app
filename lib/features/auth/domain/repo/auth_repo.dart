import '../entities/user.dart';

abstract class AuthRepo {
  Future<User?> login({required String email, required String password});

  Future<User?> loginWithGoogle();

  Future<User?> register({required String email, required String password, required String name});

  Future<User?> getCurrentUser();

  Future<void> logout();
}
