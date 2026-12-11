import 'package:flutter/material.dart';

/// Shared progress header for the multi-step feedback flow.
class FeedbackProgressHeader extends StatelessWidget {
  const FeedbackProgressHeader({
    super.key,
    required this.currentStep,
    this.totalSteps = 5,
    this.showLogo = true,
    this.onBack,
    this.leading,
    this.progressColor,
    this.stepTextColor,
  }) : assert(totalSteps > 0),
       assert(currentStep > 0 && currentStep <= totalSteps);

  final int currentStep;
  final int totalSteps;
  final bool showLogo;
  final VoidCallback? onBack;
  final Widget? leading;
  final Color? progressColor;
  final Color? stepTextColor;

  static const _animationDuration = Duration(milliseconds: 1000);
  static const _animationCurve = Cubic(0.16, 1, 0.3, 1);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final progress = currentStep / totalSteps;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (onBack != null)
                    IconButton(
                      onPressed: onBack,
                      icon: const Icon(Icons.arrow_back, size: 20),
                      style: IconButton.styleFrom(
                        fixedSize: const Size(40, 40),
                        backgroundColor: colors.surfaceContainerLow,
                        side: BorderSide(color: colors.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    )
                  else if (leading != null)
                    SizedBox(height: 48, child: Center(child: leading))
                  else if (showLogo)
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: Center(
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.sensors,
                            size: 22,
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 40, height: 40),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Text(
                      'Step $currentStep / $totalSteps',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: stepTextColor ?? colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: progress),
                  duration: _animationDuration,
                  curve: _animationCurve,
                  builder: (context, value, child) => LinearProgressIndicator(
                    value: value,
                    minHeight: 6,
                    backgroundColor: colors.surfaceContainerHigh,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      progressColor ?? colors.primary,
                    ),
                    semanticsLabel: 'Feedback progress',
                    semanticsValue: 'Step $currentStep of $totalSteps',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
