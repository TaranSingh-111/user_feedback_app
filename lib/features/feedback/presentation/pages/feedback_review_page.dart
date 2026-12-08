import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_bloc.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_event.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_state.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/feedback_thank_you_page.dart';

class FeedbackReviewPage extends StatelessWidget {
  const FeedbackReviewPage({
    super.key,
    required this.feedback,
    this.onViewFeedback,
    this.onSubmitAnother,
    this.onFinish,
  });

  final feedback_entity.Feedback feedback;
  final VoidCallback? onViewFeedback;
  final VoidCallback? onSubmitAnother;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeedbackBloc, FeedbackState>(
      listenWhen: (previous, current) =>
          previous.operationStatus != current.operationStatus ||
          previous.operationErrorMessage != current.operationErrorMessage,
      listener: (context, state) {
        if (state.operationStatus == OperationStatus.success &&
            state.successMessage == 'Feedback saved') {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => FeedbackThankYouPage(
                onViewFeedback: onViewFeedback,
                onSubmitAnother: onSubmitAnother,
                onFinish: onFinish,
              ),
            ),
          );
        } else if (state.operationStatus == OperationStatus.error &&
            state.operationErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.operationErrorMessage!)),
          );
        }
      },
      builder: (context, state) {
        final isSaving = state.operationStatus == OperationStatus.loading;
        final media = feedback.media;

        return Scaffold(
          appBar: AppBar(title: const Text('Review feedback')),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(24),
                        children: [
                          Text(
                            'Review before submitting',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 20),
                          _ReviewSection(
                            title: 'Submitter',
                            rows: [
                              _ReviewRow('Name', feedback.submitter.name),
                              _ReviewRow('Email', feedback.submitter.email),
                              _ReviewRow('Contact', feedback.submitter.contact),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _ReviewSection(
                            title: 'Issue',
                            rows: [
                              _ReviewRow('Device model', feedback.deviceModel),
                              _ReviewRow('Issue', feedback.issue),
                              _ReviewRow('Description', feedback.description),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _ReviewSection(
                            title: 'Attachments (${media.length})',
                            rows: media.isEmpty
                                ? const [_ReviewRow('Media', 'None attached')]
                                : media
                                    .map(
                                      (item) => _ReviewRow(
                                        item.type.name,
                                        item.fileName ?? item.localPath,
                                      ),
                                    )
                                    .toList(),
                          ),
                          if (state.operationStatus == OperationStatus.error &&
                              state.operationErrorMessage != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              state.operationErrorMessage!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                      child: SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: isSaving
                              ? null
                              : () => context.read<FeedbackBloc>().add(
                                    FeedbackEvent.saveFeedback(
                                      feedback: feedback,
                                    ),
                                  ),
                          child: isSaving
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Submit feedback'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ReviewSection extends StatelessWidget {
  const _ReviewSection({required this.title, required this.rows});

  final String title;
  final List<_ReviewRow> rows;

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...rows.map(
              (row) => Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(row.label, style: Theme.of(context).textTheme.labelMedium),
                    const SizedBox(height: 2),
                    Text(row.value),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow {
  const _ReviewRow(this.label, this.value);

  final String label;
  final String value;
}
