import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_bloc.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_event.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_state.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/feedback_thank_you_page.dart';
import 'package:user_feedback_app/features/feedback/presentation/widgets/feedback_progress_header.dart';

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
                feedback: feedback,
                onViewFeedback: onViewFeedback,
                onSubmitAnother: onSubmitAnother,
                onFinish: onFinish,
              ),
            ),
          );
        } else if (state.operationStatus == OperationStatus.error &&
            state.operationErrorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.operationErrorMessage!)));
        }
      },
      builder: (context, state) {
        final isSaving = state.operationStatus == OperationStatus.loading;
        final media = feedback.media;

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                FeedbackProgressHeader(
                  currentStep: 4,
                  onBack: () {
                    Navigator.of(context).maybePop();
                  },
                ),
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        children: [
                          Expanded(
                            child: ListView(
                              padding: const EdgeInsets.fromLTRB(
                                20,
                                24,
                                20,
                                20,
                              ),
                              children: [
                                Text(
                                  'Review before submitting',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineLarge,
                                ),
                                const SizedBox(height: 20),
                                _ReviewSection(
                                  title: 'Submitter',
                                  rows: [
                                    _ReviewRow('Name', feedback.submitter.name),
                                    _ReviewRow(
                                      'Email',
                                      feedback.submitter.email,
                                    ),
                                    _ReviewRow(
                                      'Contact',
                                      feedback.submitter.contact,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                _ReviewSection(
                                  title: 'Issue',
                                  rows: [
                                    _ReviewRow(
                                      'Device model',
                                      feedback.deviceModel,
                                    ),
                                    _ReviewRow('Issue', feedback.issue),
                                    _ReviewRow(
                                      'Description',
                                      feedback.description,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                _ReviewSection(
                                  title: 'Attachments (${media.length})',
                                  rows: media.isEmpty
                                      ? const [
                                          _ReviewRow('Media', 'None attached'),
                                        ]
                                      : media
                                            .map(
                                              (item) => _ReviewRow(
                                                item.type.name,
                                                item.fileName ?? item.localPath,
                                              ),
                                            )
                                            .toList(),
                                ),
                                if (state.operationStatus ==
                                        OperationStatus.error &&
                                    state.operationErrorMessage != null) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    state.operationErrorMessage!,
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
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
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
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
                                    : Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Submit feedback',
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge
                                                ?.copyWith(
                                                  color: Theme.of(
                                                    context,
                                                  ).colorScheme.onPrimary,
                                                ),
                                          ),
                                          const SizedBox(width: 8),
                                          Icon(
                                            Icons.send,
                                            size: 20,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onPrimary,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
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
    final colors = Theme.of(context).colorScheme;

    return Card.outlined(
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant),
      ),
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
                    Text(
                      row.label,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      row.value,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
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
