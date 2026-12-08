import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'feedback_database.g.dart';

@DriftDatabase(include: {'feedback_schema.drift'})
class FeedbackDatabase extends _$FeedbackDatabase {
  FeedbackDatabase({QueryExecutor? executor})
      : super(executor ?? driftDatabase(name: 'user_feedback'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) async {
          await migrator.createAll();
        },
        beforeOpen: (_) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
