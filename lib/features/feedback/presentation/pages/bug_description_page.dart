import 'package:flutter/material.dart';

/// Returns the issue details collected on this form.
typedef BugDescriptionCallback = void Function({
  required String deviceModel,
  required String issue,
  required String description,
});

class BugDescriptionPage extends StatefulWidget {
  const BugDescriptionPage({
    super.key,
    required this.onContinue,
    this.initialDeviceModel = '',
    this.initialIssue = '',
    this.initialDescription = '',
  });

  final BugDescriptionCallback onContinue;
  final String initialDeviceModel;
  final String initialIssue;
  final String initialDescription;

  @override
  State<BugDescriptionPage> createState() => _BugDescriptionPageState();
}

class _BugDescriptionPageState extends State<BugDescriptionPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _deviceModelController;
  late final TextEditingController _issueController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _deviceModelController =
        TextEditingController(text: widget.initialDeviceModel);
    _issueController = TextEditingController(text: widget.initialIssue);
    _descriptionController =
        TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose() {
    _deviceModelController.dispose();
    _issueController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;

    widget.onContinue(
      deviceModel: _deviceModelController.text.trim(),
      issue: _issueController.text.trim(),
      description: _descriptionController.text.trim(),
    );
  }

  String? _required(String? value, String label) {
    return value == null || value.trim().isEmpty ? 'Enter $label' : null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Issue details')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Tell us about the problem',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Include the device model and a clear description of what happened.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _deviceModelController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Device model',
                        hintText: 'For example, Pixel 9',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => _required(value, 'the device model'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _issueController,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Issue',
                        hintText: 'Briefly summarize the problem',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => _required(value, 'an issue'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _descriptionController,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.newline,
                      minLines: 5,
                      maxLines: 8,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        hintText: 'Describe what happened and how to reproduce it',
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => _required(value, 'a description'),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _continue,
                      child: const Text('Continue'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
