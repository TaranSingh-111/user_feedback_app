import 'package:flutter/material.dart';

class FeedbackThankYouPage extends StatelessWidget {
  const FeedbackThankYouPage({
    super.key,
    this.onViewFeedback,
    this.onSubmitAnother,
    this.onFinish,
  });

  final VoidCallback? onViewFeedback;
  final VoidCallback? onSubmitAnother;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Feedback submitted'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 88,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Thank you!',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Your feedback has been saved. We appreciate you taking the time to help improve the app.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  if (onViewFeedback != null || onSubmitAnother != null) ...[
                    const SizedBox(height: 32),
                    if (onViewFeedback != null)
                      FilledButton(
                        onPressed: onViewFeedback,
                        child: const Text('View feedback'),
                      ),
                    if (onViewFeedback != null && onSubmitAnother != null)
                      const SizedBox(height: 8),
                    if (onSubmitAnother != null)
                      OutlinedButton(
                        onPressed: onSubmitAnother,
                        child: const Text('Submit another'),
                      ),
                  ],
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: onFinish ??
                        () => Navigator.of(context).popUntil(
                              (route) => route.isFirst,
                            ),
                    icon: const Icon(Icons.home_outlined),
                    label: const Text('Finish'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
