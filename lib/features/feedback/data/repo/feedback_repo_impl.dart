import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:user_feedback_app/features/feedback/data/data_source/device_media_picker.dart';
import 'package:user_feedback_app/features/feedback/data/data_source/device_media_storage.dart';
import 'package:user_feedback_app/features/feedback/data/data_source/feedback_local_data_source.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_media_model.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_model.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart' as domain;
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';
import 'package:user_feedback_app/features/feedback/domain/repo/feedback_repo.dart';

class FeedbackRepoImpl implements FeedbackRepo {
  FeedbackRepoImpl(
    this._localDataSource, {
    DeviceMediaPicker? mediaPicker,
    DeviceMediaStorage? mediaStorage,
  }) : _mediaPicker = mediaPicker ?? DeviceMediaPicker(),
       _mediaStorage = mediaStorage ?? DeviceMediaStorage();

  final FeedbackLocalDataSource _localDataSource;
  final DeviceMediaPicker _mediaPicker;
  final DeviceMediaStorage _mediaStorage;

  @override
  Future<void> saveFeedback({required domain.Feedback feedback}) {
    return _localDataSource.save(feedback.toModel());
  }

  @override
  Future<List<domain.Feedback>> getFeedbackList() async {
    final models = await _localDataSource.getAll();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<domain.Feedback?> getFeedbackById({required String id}) async {
    final model = await _localDataSource.getById(id: id);
    return model?.toEntity();
  }

  @override
  Future<String> exportFeedbacks() async {
    final feedbacks = await _localDataSource.getAll();
    final rows = <List<String>>[
      [
        'id',
        'user_uid',
        'user_email',
        'user_display_name',
        'submitter_name',
        'submitter_email',
        'submitter_contact',
        'device_model',
        'issue',
        'description',
        'media',
      ],
      ...feedbacks.map(
        (feedback) => [
          feedback.id,
          feedback.user.uid,
          feedback.user.email ?? '',
          feedback.user.displayName ?? '',
          feedback.submitter.name,
          feedback.submitter.email,
          feedback.submitter.contact,
          feedback.deviceModel,
          feedback.issue,
          feedback.description,
          jsonEncode(
            feedback.media
                .map(
                  (media) => {
                    'type': media.type.name,
                    'localPath': media.localPath,
                    'fileName': media.fileName,
                    'mimeType': media.mimeType,
                    'sizeBytes': media.sizeBytes,
                  },
                )
                .toList(),
          ),
        ],
      ),
    ];

    final csv = rows.map((row) => row.map(_escapeCsv).join(',')).join('\r\n');
    final String exportBasePath;
    if (Platform.isAndroid) {
      final mediaDirectoryPath = await const MethodChannel(
        'user_feedback_app/storage',
      ).invokeMethod<String>('getExternalMediaDirectory');
      if (mediaDirectoryPath == null) {
        throw StateError('Android external media directory is unavailable.');
      }
      exportBasePath = mediaDirectoryPath;
    } else {
      exportBasePath = (await getApplicationDocumentsDirectory()).path;
    }
    final exportDirectory = Directory(
      '$exportBasePath${Platform.pathSeparator}feedback_exports',
    );
    await exportDirectory.create(recursive: true);

    final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-');
    final file = File(
      '${exportDirectory.path}${Platform.pathSeparator}feedback_$timestamp.csv',
    );
    await file.writeAsString(csv, flush: true);
    return file.path;
  }

  @override
  Future<List<FeedbackMedia>> pickImages() async {
    final models = await _mediaPicker.pickImages();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<FeedbackMedia?> pickVideo() async {
    final model = await _mediaPicker.pickVideo();
    return model?.toEntity();
  }

  @override
  Future<List<FeedbackMedia>> persistMedia({
    required String feedbackId,
    required List<FeedbackMedia> media,
  }) async {
    final mediaModels = media.map((item) => item.toModel()).toList();
    final persistedModels = await _mediaStorage.persistForFeedback(
      feedbackId: feedbackId,
      media: mediaModels,
    );
    return persistedModels.map((item) => item.toEntity()).toList();
  }

  @override
  Future<void> deleteMediaFiles({required List<FeedbackMedia> media}) async {
    for (final item in media) {
      await _mediaStorage.deleteMedia(item.toModel());
    }
  }

  String _escapeCsv(String value) => '"${value.replaceAll('"', '""')}"';
}
