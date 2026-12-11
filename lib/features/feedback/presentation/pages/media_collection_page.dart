import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_bloc.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_event.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_state.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/feedback_review_page.dart';
import 'package:user_feedback_app/features/feedback/presentation/widgets/feedback_progress_header.dart';

class MediaCollectionPage extends StatelessWidget {
  const MediaCollectionPage({
    super.key,
    required this.feedback,
    this.onContinue,
    this.onFinish,
  });

  final feedback_entity.Feedback feedback;
  final ValueChanged<feedback_entity.Feedback>? onContinue;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeedbackBloc, FeedbackState>(
      builder: (context, state) {
        final media = state.selectedMedia;
        final imageCount = media
            .where((item) => item.type == FeedbackMediaType.image)
            .length;
        final videoCount = media
            .where((item) => item.type == FeedbackMediaType.video)
            .length;
        final isSaving = state.operationStatus == OperationStatus.loading;
        final isPicking = state.mediaStatus == OperationStatus.loading;

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                FeedbackProgressHeader(
                  currentStep: 3,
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
                                  'Add photos or videos',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineLarge,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Attach media to help explain the issue. You can also continue without attachments.',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _AddMediaCard(
                                        icon: Icons.image_outlined,
                                        label: 'Add images',
                                        onPressed: isPicking || isSaving
                                            ? null
                                            : () => context
                                                  .read<FeedbackBloc>()
                                                  .add(
                                                    const FeedbackEvent.pickImages(),
                                                  ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _AddMediaCard(
                                        icon: Icons.videocam_outlined,
                                        label: 'Add videos',
                                        onPressed: isPicking || isSaving
                                            ? null
                                            : () => context
                                                  .read<FeedbackBloc>()
                                                  .add(
                                                    const FeedbackEvent.pickVideo(),
                                                  ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (isPicking) ...[
                                  const SizedBox(height: 16),
                                  LinearProgressIndicator(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.surfaceContainerHigh,
                                  ),
                                ],
                                if (state.mediaErrorMessage != null) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    state.mediaErrorMessage!,
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Text(
                                      'Attachments',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    const Spacer(),
                                    Text(
                                      '$imageCount images · $videoCount videos',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                if (media.isEmpty)
                                  const _EmptyMediaCard()
                                else
                                  ...media.map(
                                    (item) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: _MediaRow(
                                        media: item,
                                        onRemove: isSaving
                                            ? null
                                            : () => context
                                                  .read<FeedbackBloc>()
                                                  .add(
                                                    FeedbackEvent.removeSelectedMedia(
                                                      localPath: item.localPath,
                                                    ),
                                                  ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                            child: SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: isPicking || isSaving
                                    ? null
                                    : () {
                                        final completedFeedback = feedback
                                            .copyWith(media: media);
                                        final continueCallback = onContinue;
                                        if (continueCallback != null) {
                                          continueCallback(completedFeedback);
                                          return;
                                        }

                                        final bloc = context
                                            .read<FeedbackBloc>();
                                        Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                            builder: (_) => BlocProvider.value(
                                              value: bloc,
                                              child: FeedbackReviewPage(
                                                feedback: completedFeedback,
                                                onFinish: onFinish,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Continue to review',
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
                                      Icons.arrow_forward,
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

class _AddMediaCard extends StatelessWidget {
  const _AddMediaCard({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Theme.of(context).colorScheme.primary),
      label: Text(label, style: Theme.of(context).textTheme.labelLarge),
      style: OutlinedButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

class _EmptyMediaCard extends StatelessWidget {
  const _EmptyMediaCard();

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        child: Column(
          children: [
            Icon(
              Icons.perm_media_outlined,
              size: 36,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            const Text('No media added yet'),
            const SizedBox(height: 4),
            Text(
              'Images and videos you add will appear here.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _MediaRow extends StatelessWidget {
  const _MediaRow({required this.media, required this.onRemove});

  final FeedbackMedia media;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final isImage = media.type == FeedbackMediaType.image;
    final segments = media.localPath.split(RegExp(r'[/\\]'));
    final title = media.fileName ?? segments.last;

    return Card.outlined(
      child: ListTile(
        leading: Icon(isImage ? Icons.image_outlined : Icons.videocam_outlined),
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(isImage ? 'Image' : 'Video'),
        trailing: IconButton(
          tooltip: 'Remove attachment',
          onPressed: onRemove,
          icon: const Icon(Icons.close),
        ),
      ),
    );
  }
}
