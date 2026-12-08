import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/auth/domain/entities/user.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart'
    as feedback_entity;
import 'package:user_feedback_app/features/feedback/domain/entities/submitter.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_bloc.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/bug_description_page.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/media_collection_page.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/submitter_details_page.dart';

/// Coordinates the submitter, issue, media, and review steps for one feedback.
class FeedbackFlowPage extends StatefulWidget {
  const FeedbackFlowPage({super.key, required this.user});

  final User user;

  @override
  State<FeedbackFlowPage> createState() => _FeedbackFlowPageState();
}

class _FeedbackFlowPageState extends State<FeedbackFlowPage> {
  Submitter? _submitter;
  String _deviceModel = '';
  String _issue = '';
  String _description = '';
  int _draftGeneration = 0;

  void _finishFeedback() {
    setState(() {
      _submitter = null;
      _deviceModel = '';
      _issue = '';
      _description = '';
      _draftGeneration++;
    });
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _openIssueDetails(Submitter submitter) {
    _submitter = submitter;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BugDescriptionPage(
          initialDeviceModel: _deviceModel,
          initialIssue: _issue,
          initialDescription: _description,
          onContinue: _openMediaCollection,
        ),
      ),
    );
  }

  void _openMediaCollection({
    required String deviceModel,
    required String issue,
    required String description,
  }) {
    _deviceModel = deviceModel;
    _issue = issue;
    _description = description;

    final submitter = _submitter;
    if (submitter == null) return;

    final feedback = feedback_entity.Feedback(
      id: '${widget.user.uid}-${DateTime.now().microsecondsSinceEpoch}',
      user: widget.user,
      submitter: submitter,
      deviceModel: deviceModel,
      issue: issue,
      description: description,
    );
    final bloc = context.read<FeedbackBloc>();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: MediaCollectionPage(
            feedback: feedback,
            onFinish: _finishFeedback,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubmitterDetailsPage(
      key: ValueKey(_draftGeneration),
      onContinue: _openIssueDetails,
    );
  }
}
