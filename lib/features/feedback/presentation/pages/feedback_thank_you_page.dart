import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/presentation/widgets/feedback_progress_header.dart';

class FeedbackThankYouPage extends StatelessWidget {
  const FeedbackThankYouPage({
    super.key,
    this.onViewFeedback,
    this.onSubmitAnother,
    this.onFinish,
    this.feedback,
  });

  final VoidCallback? onViewFeedback;
  final VoidCallback? onSubmitAnother;
  final VoidCallback? onFinish;
  final feedback_entity.Feedback? feedback;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            FeedbackProgressHeader(
              currentStep: 5,
              showLogo: false,
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colors.tertiary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.check_circle,
                      size: 20,
                      color: colors.onTertiary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Report received',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ],
              ),
              progressColor: colors.tertiary,
              stepTextColor: colors.tertiary,
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0, end: 1),
                            duration: const Duration(milliseconds: 600),
                            curve: const Cubic(0.16, 1, 0.3, 1),
                            builder: (context, value, child) => Opacity(
                              opacity: value,
                              child: Transform.scale(
                                scale: 0.7 + (0.3 * value),
                                child: child,
                              ),
                            ),
                            child: Container(
                              width: 112,
                              height: 112,
                              decoration: BoxDecoration(
                                color: colors.surfaceContainerLowest,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colors.tertiary,
                                  width: 3,
                                ),
                              ),
                              child: Icon(
                                Icons.check,
                                size: 64,
                                color: colors.tertiary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Thank you!',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displayMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Your feedback has been saved. We appreciate you taking the time to help improve the app.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        if (feedback != null) ...[
                          const SizedBox(height: 24),
                          _TicketReceiptCard(feedback: feedback!),
                        ],
                        if (onViewFeedback != null ||
                            onSubmitAnother != null) ...[
                          const SizedBox(height: 32),
                          if (onViewFeedback != null)
                            OutlinedButton(
                              onPressed: onViewFeedback,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                side: BorderSide(color: colors.outlineVariant),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                'View feedback',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                          if (onViewFeedback != null && onSubmitAnother != null)
                            const SizedBox(height: 8),
                          if (onSubmitAnother != null)
                            OutlinedButton(
                              onPressed: onSubmitAnother,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                side: BorderSide(color: colors.outlineVariant),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                'Submit another',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed:
                          onFinish ??
                          () => Navigator.of(
                            context,
                          ).popUntil((route) => route.isFirst),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Return to device home',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TicketReceiptCard extends StatelessWidget {
  const _TicketReceiptCard({required this.feedback});

  final feedback_entity.Feedback feedback;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card.outlined(
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ticket reference',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '#${feedback.id}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: feedback.id));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ticket ID copied')),
                    );
                  },
                  icon: const Icon(Icons.content_copy, size: 16),
                  label: const Text('Copy ID'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: colors.outlineVariant),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Device',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: Text(
                    feedback.deviceModel,
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Status',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  'Received',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.tertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
