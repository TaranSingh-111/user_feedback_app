import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_media_model.dart';

/// Copies picked media out of temporary picker storage into app-owned storage.
class DeviceMediaStorage {
  Future<List<FeedbackMediaModel>> persistForFeedback({
    required String feedbackId,
    required List<FeedbackMediaModel> media,
  }) async {
    if (media.isEmpty) return const [];

    final documentsDirectory = await getApplicationDocumentsDirectory();
    final feedbackDirectory = Directory(
      '${documentsDirectory.path}${Platform.pathSeparator}'
      'feedback_media${Platform.pathSeparator}${_safeSegment(feedbackId)}',
    );
    await feedbackDirectory.create(recursive: true);

    final copiedFiles = <File>[];
    try {
      final persistedMedia = <FeedbackMediaModel>[];
      for (var index = 0; index < media.length; index++) {
        final item = media[index];
        final source = File(item.localPath);
        if (!await source.exists()) {
          throw FileSystemException(
            'Selected media file no longer exists',
            item.localPath,
          );
        }

        final originalName = item.fileName ?? _lastPathSegment(item.localPath);
        final safeName = _safeFileName(originalName);
        final storedName =
            '${DateTime.now().microsecondsSinceEpoch}_${index}_$safeName';
        final destination = File(
          '${feedbackDirectory.path}${Platform.pathSeparator}$storedName',
        );
        final copied = await source.copy(destination.path);
        copiedFiles.add(copied);

        persistedMedia.add(
          item.copyWith(
            localPath: copied.path,
            fileName: storedName,
            sizeBytes: await copied.length(),
          ),
        );
      }
      return persistedMedia;
    } catch (_) {
      for (final copied in copiedFiles) {
        if (await copied.exists()) await copied.delete();
      }
      rethrow;
    }
  }

  Future<void> deleteMedia(FeedbackMediaModel media) async {
    final file = File(media.localPath);
    if (await file.exists()) await file.delete();
  }

  Future<void> deleteForFeedback(String feedbackId) async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final feedbackDirectory = Directory(
      '${documentsDirectory.path}${Platform.pathSeparator}'
      'feedback_media${Platform.pathSeparator}${_safeSegment(feedbackId)}',
    );
    if (await feedbackDirectory.exists()) {
      await feedbackDirectory.delete(recursive: true);
    }
  }

  String _lastPathSegment(String path) => path.split(RegExp(r'[/\\]')).last;

  String _safeSegment(String value) {
    final safe = value.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    return safe.isEmpty ? 'feedback' : safe;
  }

  String _safeFileName(String value) {
    final safe = _lastPathSegment(value)
        .replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    return safe.isEmpty ? 'attachment' : safe;
  }
}
