import '../../data/data_sources/local/database_service.dart';
import '../widgets/finished_list.dart';
import 'package:flutter/material.dart';
import '../widgets/ongoing_list.dart';
import 'global_management.dart';

class FlockScreen extends StatelessWidget {
  const FlockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    FlockDatabase database = FlockDatabase('flocks');
    return GlobalManagement(
      ongoing: const OngoingList(titleText: 'Flock', collectionId: 'flocks'),
      finished: const FinishedList(collectionId: 'flocks'),
      database: database,
      title: 'Your Flocks',
      dialogTitle: 'Flock',
      textboxTitle: 'Flock Name',
    );
  }
}
