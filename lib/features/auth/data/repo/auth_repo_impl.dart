import '../../domain/entities/user.dart';
import '../../domain/repo/auth_repo.dart';
import '../data_source/auth_remote_data_source.dart';
import '../models/user_model.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepoImpl(this._remoteDataSource);

  @override
  Future<User> login({required String email, required String password}) async {
    final userModel = await _remoteDataSource.login(
      email: email,
      password: password,
    );
    return userModel.toEntity();
  }

  @override
  Future<User?> loginWithGoogle() async {
    final userModel = await _remoteDataSource.loginWithGoogle();

    return userModel.toEntity();
  }


  @override
  Future<User?> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final userModel = await _remoteDataSource.register(
      email: email,
      password: password,
      name: name,
    );
    return userModel.toEntity();
  }

  @override
  Future<User?> getCurrentUser() async {
    final userModel = await _remoteDataSource.getCurrentUser();
    return userModel?.toEntity();
  }

  @override
  Future<void> logout() => _remoteDataSource.logout();
}
