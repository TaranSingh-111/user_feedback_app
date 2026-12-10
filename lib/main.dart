import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/data/data_source/auth_remote_data_source.dart';
import 'features/auth/data/repo/auth_repo_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/auth_gate.dart';
import 'features/feedback/data/data_source/feedback_local_data_source.dart';
import 'features/feedback/data/database/feedback_database.dart';
import 'features/feedback/data/repo/feedback_repo_impl.dart';
import 'features/feedback/presentation/bloc/feedback_bloc.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final authRemoteDataSource = AuthRemoteDataSource();
  final authRepo = AuthRepoImpl(authRemoteDataSource);
  final currentUser = await authRepo.getCurrentUser();
  final feedbackDatabase = FeedbackDatabase();
  final feedbackLocalDataSource =
      FeedbackLocalDataSource(feedbackDatabase);
  final feedbackRepo = FeedbackRepoImpl(feedbackLocalDataSource);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(authRepo, currentUser: currentUser),
        ),
        BlocProvider(
          create: (_) => FeedbackBloc(feedbackRepo: feedbackRepo),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User Feedback',
      theme: AppTheme.light,
      home: const AuthGate(),
    );
  }
}
