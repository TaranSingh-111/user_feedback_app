import 'package:flutter/material.dart';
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
  @override
  void initState() {
    super.initState();
    context.read<FeedbackBloc>().add(const FeedbackEvent.loadFeedbackList());
  }

  void _openFeedback(
    BuildContext context,
    feedback_entity.Feedback feedback,
  ) {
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
      appBar: AppBar(
        title: const Text('Feedback'),
        actions: [
          IconButton(
            tooltip: 'Export feedback to device',
            onPressed: () => context
                .read<FeedbackBloc>()
                .add(const FeedbackEvent.exportFeedbacks()),
            icon: const Icon(Icons.file_download_outlined),
          ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => context
                .read<AuthBloc>()
                .add(const AuthEvent.logoutRequested()),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: BlocListener<FeedbackBloc, FeedbackState>(
        listenWhen: (previous, current) =>
            previous.operationStatus != current.operationStatus &&
            (current.operationStatus == OperationStatus.success ||
                current.operationStatus == OperationStatus.error),
        listener: (context, state) {
          final message = state.operationStatus == OperationStatus.error
              ? state.operationErrorMessage
              : state.successMessage;
          if (message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );
          }
        },
        child: BlocBuilder<FeedbackBloc, FeedbackState>(
        builder: (context, state) {
          if (state.listStatus == LoadStatus.loading &&
              state.feedbacks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.listStatus == LoadStatus.error && state.feedbacks.isEmpty) {
            return _MessageView(
              icon: Icons.error_outline,
              message: state.listErrorMessage ?? 'Could not load feedback.',
              actionLabel: 'Try again',
              onAction: () => context
                  .read<FeedbackBloc>()
                  .add(const FeedbackEvent.loadFeedbackList()),
            );
          }

          if (state.listStatus == LoadStatus.success && state.feedbacks.isEmpty) {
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
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.feedbacks.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final feedback = state.feedbacks[index];
                return ListTile(
                  onTap: () => _openFeedback(context, feedback),
                  title: Text(
                    feedback.issue,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${feedback.deviceModel} · ${feedback.submitter.name}\n'
                    '${feedback.description}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  isThreeLine: true,
                  trailing: feedback.media.isEmpty
                      ? null
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.attach_file, size: 18),
                            const SizedBox(width: 4),
                            Text('${feedback.media.length}'),
                          ],
                        ),
                );
              },
            ),
          );
        },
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
