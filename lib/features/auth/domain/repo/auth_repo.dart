import '../entities/user.dart';

abstract class AuthRepo {
  Future<User?> login({required String email, required String password});

  Future<User?> register({required String email, required String password, required String name});

  Future<void> logout();
}
