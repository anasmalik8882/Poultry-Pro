import '../../../flock_management/data/data_sources/local/database_service.dart';
import '../../../flock_management/presentation/screens/global_management.dart';
import '../../../flock_management/presentation/widgets/finished_list.dart';
import '../../../flock_management/presentation/widgets/ongoing_list.dart';
import 'package:flutter/material.dart';

class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    FlockDatabase database = FlockDatabase('flocks');

    return GlobalManagement(
      isOwner: false,
      database: database,
      title: 'Your Flocks',
      dialogTitle: 'Flock',
      textboxTitle: 'Flock Name',
      ongoing: const OngoingList(
        titleText: 'Flock',
        collectionId: 'flocks',
        isExpanse: true,
      ),
      finished: const FinishedList(collectionId: 'flocks'),
    );
  }
}
