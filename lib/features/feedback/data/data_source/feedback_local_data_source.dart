import 'package:drift/drift.dart';
import 'package:user_feedback_app/features/auth/data/models/user_model.dart';
import 'package:user_feedback_app/features/feedback/data/database/feedback_database.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_media_model.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_model.dart';
import 'package:user_feedback_app/features/feedback/data/models/submitter_model.dart';

class FeedbackLocalDataSource {
  final FeedbackDatabase _database;

  FeedbackLocalDataSource(this._database);

  Future<void> save(FeedbackModel feedback) {
    return _database.transaction(() async {
      await _database.into(_database.feedbacks).insert(
            FeedbacksCompanion.insert(
              id: feedback.id,
              userUid: feedback.user.uid,
              userEmail: Value(feedback.user.email),
              userDisplayName: Value(feedback.user.displayName),
              submitterName: feedback.submitter.name,
              submitterEmail: feedback.submitter.email,
              submitterContact: feedback.submitter.contact,
              deviceModel: feedback.deviceModel,
              issue: feedback.issue,
              description: feedback.description,
            ),
          );

      for (final media in feedback.media) {
        await _database.into(_database.feedbackMedia).insert(
              FeedbackMediaCompanion.insert(
                feedbackId: feedback.id,
                localPath: media.localPath,
                mediaType: media.type.name,
                fileName: Value(media.fileName),
                mimeType: Value(media.mimeType),
                sizeBytes: Value(media.sizeBytes),
              ),
            );
      }
    });
  }

  Future<List<FeedbackModel>> getAll() async {
    final rows = await _database.select(_database.feedbacks).get();
    return Future.wait(rows.map(_toModel));
  }

  Future<FeedbackModel?> getById({required String id}) async {
    final row = await (_database.select(_database.feedbacks)
          ..where((feedback) => feedback.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toModel(row);
  }

  Future<FeedbackModel> _toModel(FeedbackRow row) async {
    final mediaRows = await (_database.select(_database.feedbackMedia)
          ..where((media) => media.feedbackId.equals(row.id)))
        .get();

    return FeedbackModel(
      id: row.id,
      user: UserModel(
        uid: row.userUid,
        email: row.userEmail,
        displayName: row.userDisplayName,
      ),
      submitter: SubmitterModel(
        name: row.submitterName,
        email: row.submitterEmail,
        contact: row.submitterContact,
      ),
      deviceModel: row.deviceModel,
      issue: row.issue,
      description: row.description,
      media: mediaRows
          .map(
            (media) => FeedbackMediaModel(
              localPath: media.localPath,
              type: FeedbackMediaModelType.values.byName(media.mediaType),
              fileName: media.fileName,
              mimeType: media.mimeType,
              sizeBytes: media.sizeBytes,
            ),
          )
          .toList(),
    );
  }
}
