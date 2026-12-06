import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {

  const factory UserModel({
    required String uid,
    required String? email,
    required String? displayName,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);


}

extension UserModelMapper on UserModel {
  User toEntity() {
    return User(
      uid: uid,
      email: email,
      displayName: displayName,
    );
  }
}

extension UserEntityMapper on User {
  UserModel toModel() {
    return UserModel(
      uid: uid,
      email: email,
      displayName: displayName,
    );
  }
}