import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/exception/auth_exception.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource({FirebaseAuth? firebaseAuth})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _firebaseAuth;
  Future<void>? _googleSignInInitialization;

  Future<UserModel> login({required String email, required String password}) {
    return _guard(() async {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _userModelFromCredential(credential);
    });
  }

  Future<UserModel> loginWithGoogle() {
    return _guard(() async {
      _googleSignInInitialization ??= GoogleSignIn.instance.initialize();
      await _googleSignInInitialization;

      final googleUser = await GoogleSignIn.instance.authenticate();
      final idToken = googleUser.authentication.idToken;
      if (idToken == null) {
        throw const AuthException(
          'Google sign-in did not return an ID token. Check the Firebase OAuth setup.',
        );
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );
      return _userModelFromCredential(userCredential);
    });
  }

  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
  }) {
    return _guard(() async {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthException('Registration succeeded without a user.');
      }

      await user.updateDisplayName(name);
      await user.reload();
      return _userModelFromFirebaseUser(_firebaseAuth.currentUser ?? user);
    });
  }

  Future<UserModel?> getCurrentUser() async {
    final user = await _firebaseAuth.authStateChanges().first;
    return user == null ? null : _userModelFromFirebaseUser(user);
  }

  Future<void> logout() {
    return _guard(_firebaseAuth.signOut);
  }

  UserModel _userModelFromCredential(UserCredential credential) {
    final user = credential.user;
    if (user == null) {
      throw const AuthException('Authentication succeeded without a user.');
    }
    return _userModelFromFirebaseUser(user);
  }

  UserModel _userModelFromFirebaseUser(User user) {
    return UserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on FirebaseAuthException catch (error) {
      throw AuthException(_messageFor(error), code: error.code);
    } on GoogleSignInException catch (error) {
      final message = error.code == GoogleSignInExceptionCode.canceled
          ? 'Google sign-in was cancelled.'
          : error.description ?? 'Google sign-in failed. Please try again.';
      throw AuthException(message, code: error.code.name);
    } on FirebaseException catch (error) {
      throw AuthException(
        error.message ?? 'Something went wrong. Please try again.',
        code: error.code,
      );
    }
  }

  String _messageFor(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'weak-password':
        return 'Choose a stronger password.';
      case 'operation-not-allowed':
        return 'Email and password sign-in is not enabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Unable to connect. Check your internet connection.';
      default:
        return error.message ?? 'Something went wrong. Please try again.';
    }
  }
}
