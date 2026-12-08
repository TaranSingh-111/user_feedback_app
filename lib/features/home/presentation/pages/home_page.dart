import 'package:flutter/material.dart';
import 'package:user_feedback_app/features/auth/domain/entities/user.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/feedback_flow_page.dart';
import 'package:user_feedback_app/features/feedback/presentation/pages/feedbacks_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.user});

  final User user;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          FeedbackFlowPage(user: widget.user),
          const FeedbacksListPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Submitter details',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Feedback list',
          ),
        ],
      ),
    );
  }
}
