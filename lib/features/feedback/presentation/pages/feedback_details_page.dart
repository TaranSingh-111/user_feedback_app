import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_bloc.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_event.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_state.dart';

class FeedbackDetailsPage extends StatefulWidget {
  const FeedbackDetailsPage({super.key, required this.feedbackId});

  final String feedbackId;

  @override
  State<FeedbackDetailsPage> createState() => _FeedbackDetailsPageState();
}

class _FeedbackDetailsPageState extends State<FeedbackDetailsPage> {
  @override
  void initState() {
    super.initState();
    _loadFeedback();
  }

  void _loadFeedback() {
    context.read<FeedbackBloc>().add(
      FeedbackEvent.loadFeedbackById(id: widget.feedbackId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Back',
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(Icons.arrow_back, size: 20),
                        style: IconButton.styleFrom(
                          fixedSize: const Size(40, 40),
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerLow,
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Feedback details',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: BlocBuilder<FeedbackBloc, FeedbackState>(
                builder: (context, state) {
                  final selected = state.selectedFeedback;
                  final isSelectedFeedback = selected?.id == widget.feedbackId;

                  if (state.detailStatus == LoadStatus.initial ||
                      state.detailStatus == LoadStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.detailStatus == LoadStatus.error) {
                    return _DetailsMessage(
                      icon: Icons.error_outline,
                      message:
                          state.detailErrorMessage ??
                          'Could not load feedback.',
                      actionLabel: 'Try again',
                      onAction: _loadFeedback,
                    );
                  }

                  if (selected == null) {
                    return const _DetailsMessage(
                      icon: Icons.search_off_outlined,
                      message: 'Feedback not found.',
                    );
                  }
                  if (!isSelectedFeedback) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return _FeedbackDetails(feedback: selected);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackDetails extends StatelessWidget {
  const _FeedbackDetails({required this.feedback});

  final feedback_entity.Feedback feedback;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          children: [
            Text(
              feedback.issue,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 20),
            _DetailSection(
              title: 'Submitter',
              children: [
                _DetailRow(label: 'Name', value: feedback.submitter.name),
                _DetailRow(label: 'Email', value: feedback.submitter.email),
                _DetailRow(label: 'Contact', value: feedback.submitter.contact),
              ],
            ),
            const SizedBox(height: 12),
            _DetailSection(
              title: 'Issue',
              children: [
                _DetailRow(label: 'Device model', value: feedback.deviceModel),
                _DetailRow(label: 'Issue', value: feedback.issue),
                _DetailRow(label: 'Description', value: feedback.description),
              ],
            ),
            const SizedBox(height: 12),
            _DetailSection(
              title: 'Account',
              children: [
                _DetailRow(label: 'User ID', value: feedback.user.uid),
                _DetailRow(label: 'Email', value: feedback.user.email ?? '—'),
                _DetailRow(
                  label: 'Display name',
                  value: feedback.user.displayName ?? '—',
                ),
              ],
            ),
            const SizedBox(height: 12),
            _DetailSection(
              title: 'Attachments (${feedback.media.length})',
              children: feedback.media.isEmpty
                  ? [const Text('No media attached.')]
                  : feedback.media
                        .map((media) => _MediaDetails(media: media))
                        .toList(),
            ),
            const SizedBox(height: 12),
            _DetailRow(label: 'Feedback ID', value: feedback.id),
          ],
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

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
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelMedium),
          const SizedBox(height: 2),
          SelectableText(value, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _MediaDetails extends StatelessWidget {
  const _MediaDetails({required this.media});

  final FeedbackMedia media;

  @override
  Widget build(BuildContext context) {
    final icon = media.type == FeedbackMediaType.image
        ? Icons.image_outlined
        : Icons.videocam_outlined;
    final title =
        media.fileName ?? media.localPath.split(RegExp(r'[/\\]')).last;
    final size = media.sizeBytes == null
        ? 'Unknown size'
        : '${(media.sizeBytes! / (1024 * 1024)).toStringAsFixed(2)} MB';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${media.type.name} · $size'),
          if (media.mimeType != null) Text(media.mimeType!),
          SelectableText(media.localPath),
        ],
      ),
    );
  }
}

class _DetailsMessage extends StatelessWidget {
  const _DetailsMessage({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 12),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
