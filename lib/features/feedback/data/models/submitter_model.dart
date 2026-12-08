import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/submitter.dart';

part 'submitter_model.freezed.dart';
part 'submitter_model.g.dart';

@freezed
abstract class SubmitterModel with _$SubmitterModel {
  const factory SubmitterModel({
    required String name,
    required String email,
    required String contact,
  }) = _SubmitterModel;

  factory SubmitterModel.fromJson(Map<String, dynamic> json) =>
      _$SubmitterModelFromJson(json);
}

extension SubmitterModelMapper on SubmitterModel {
  Submitter toEntity() {
    return Submitter(
      name: name,
      email: email,
      contact: contact,
    );
  }
}

extension SubmitterEntityMapper on Submitter {
  SubmitterModel toModel() {
    return SubmitterModel(
      name: name,
      email: email,
      contact: contact,
    );
  }
}
