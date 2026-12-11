import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:user_feedback_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_bloc.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_event.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_state.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/feedback_details_page.dart';

class FeedbacksListPage extends StatefulWidget {
  const FeedbacksListPage({super.key, this.onFeedbackTap});

  final ValueChanged<feedback_entity.Feedback>? onFeedbackTap;

  @override
  State<FeedbacksListPage> createState() => _FeedbacksListPageState();
}

class _FeedbacksListPageState extends State<FeedbacksListPage> {
  final LocalAuthentication _localAuthentication = LocalAuthentication();
  bool _isVerifyingExport = false;

  Future<void> _verifyAndExport() async {
    if (_isVerifyingExport) return;
    setState(() => _isVerifyingExport = true);

    try {
      final canCheckBiometrics = await _localAuthentication.canCheckBiometrics;
      final availableBiometrics = await _localAuthentication.getAvailableBiometrics();
      if (!canCheckBiometrics || availableBiometrics.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Set up fingerprint verification on this device to export feedback.'),
            ),
          );
        }
        return;
      }

      final authenticated = await _localAuthentication.authenticate(
        localizedReason: 'Verify your identity to export feedback',
        options: const AuthenticationOptions(biometricOnly: true),
      );
      if (authenticated && mounted) {
        context.read<FeedbackBloc>().add(const FeedbackEvent.exportFeedbacks());
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Biometric verification failed. Please try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => _isVerifyingExport = false);
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<FeedbackBloc>().add(const FeedbackEvent.loadFeedbackList());
  }

  void _openFeedback(BuildContext context, feedback_entity.Feedback feedback) {
    final onFeedbackTap = widget.onFeedbackTap;
    if (onFeedbackTap != null) {
      onFeedbackTap(feedback);
      return;
    }

    final bloc = context.read<FeedbackBloc>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: FeedbackDetailsPage(feedbackId: feedback.id),
        ),
      ),
    );
  }

  Future<void> _refresh() async {
    final bloc = context.read<FeedbackBloc>();
    final finishedLoading = bloc.stream.firstWhere(
      (state) =>
          state.listStatus == LoadStatus.success ||
          state.listStatus == LoadStatus.error,
    );
    bloc.add(const FeedbackEvent.loadFeedbackList());
    await finishedLoading;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isVerifyingExport ? null : _verifyAndExport,
        tooltip: 'Export feedback to device',
        icon: Icon(
          Icons.file_download_outlined,
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        label: Text(
          'Export',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 48,
                        height: 48,
                        child: Center(
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.sensors,
                              size: 22,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => context.read<AuthBloc>().add(
                          const AuthEvent.logoutRequested(),
                        ),
                        icon: Icon(Icons.logout, color: Theme.of(context).colorScheme.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: BlocListener<FeedbackBloc, FeedbackState>(
                listenWhen: (previous, current) =>
                    previous.operationStatus != current.operationStatus &&
                    (current.operationStatus == OperationStatus.success ||
                        current.operationStatus == OperationStatus.error),
                listener: (context, state) {
                  final message = state.operationStatus == OperationStatus.error
                      ? state.operationErrorMessage
                      : state.successMessage;
                  if (message != null) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(message)));
                  }
                },
                child: BlocBuilder<FeedbackBloc, FeedbackState>(
                  builder: (context, state) {
                    if (state.listStatus == LoadStatus.loading &&
                        state.feedbacks.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.listStatus == LoadStatus.error &&
                        state.feedbacks.isEmpty) {
                      return _MessageView(
                        icon: Icons.error_outline,
                        message:
                            state.listErrorMessage ??
                            'Could not load feedback.',
                        actionLabel: 'Try again',
                        onAction: () => context.read<FeedbackBloc>().add(
                          const FeedbackEvent.loadFeedbackList(),
                        ),
                      );
                    }

                    if (state.listStatus == LoadStatus.success &&
                        state.feedbacks.isEmpty) {
                      return RefreshIndicator(
                        onRefresh: _refresh,
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 180),
                            _MessageView(
                              icon: Icons.inbox_outlined,
                              message: 'No feedback has been submitted yet.',
                            ),
                          ],
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: _refresh,
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 88),
                        itemCount: state.feedbacks.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final feedback = state.feedbacks[index];
                          final colors = Theme.of(context).colorScheme;

                          return Card.outlined(
                            margin: EdgeInsets.zero,
                            clipBehavior: Clip.antiAlias,
                            color: colors.surfaceContainerLowest,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(color: colors.outlineVariant),
                            ),
                            child: ListTile(
                              onTap: () => _openFeedback(context, feedback),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              title: Text(
                                feedback.issue,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '${feedback.deviceModel} · ${feedback.submitter.name}\n'
                                  '${feedback.description}',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                              isThreeLine: true,
                              trailing: feedback.media.isEmpty
                                  ? null
                                  : Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.attach_file,
                                          size: 18,
                                          color: colors.onSurfaceVariant,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${feedback.media.length}',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelMedium,
                                        ),
                                      ],
                                    ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({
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
              const SizedBox(height: 16),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
