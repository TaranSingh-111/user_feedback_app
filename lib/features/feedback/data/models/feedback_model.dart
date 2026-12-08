import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:user_feedback_app/features/auth/data/models/user_model.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_media_model.dart';
import 'package:user_feedback_app/features/feedback/data/models/submitter_model.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart';

part 'feedback_model.freezed.dart';
part 'feedback_model.g.dart';

@freezed
abstract class FeedbackModel with _$FeedbackModel {
  const factory FeedbackModel({
    required String id,
    required UserModel user,
    required SubmitterModel submitter,
    required String deviceModel,
    required String issue,
    required String description,
    @Default([]) List<FeedbackMediaModel> media,
  }) = _FeedbackModel;

  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);
}

extension FeedbackModelMapper on FeedbackModel {
  Feedback toEntity() {
    return Feedback(
      id: id,
      user: user.toEntity(),
      submitter: submitter.toEntity(),
      deviceModel: deviceModel,
      issue: issue,
      description: description,
      media: media.map((item) => item.toEntity()).toList(),
    );
  }
}

extension FeedbackEntityMapper on Feedback {
  FeedbackModel toModel() {
    return FeedbackModel(
      id: id,
      user: user.toModel(),
      submitter: submitter.toModel(),
      deviceModel: deviceModel,
      issue: issue,
      description: description,
      media: media.map((item) => item.toModel()).toList(),
    );
  }
}
