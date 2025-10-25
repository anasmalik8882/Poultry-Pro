import '../../data/data_sources/local/database_service.dart';
import '../widgets/finished_list.dart';
import 'package:flutter/material.dart';
import '../widgets/ongoing_list.dart';
import 'global_management.dart';

class TasksScreen extends StatelessWidget {
  final String title, memberEmail, flockId, phoneNumber;
  const TasksScreen(
      {super.key,
      required this.title,
      required this.memberEmail,
      required this.flockId, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    FlockDatabase database = FlockDatabase('tasks', task: true);
    return GlobalManagement(
      ongoing: OngoingList(
        flockId: flockId,
        titleText: 'Task',
        email: memberEmail,
        phone: phoneNumber,
        collectionId: 'tasks'
      ),
      finished: FinishedList(
        flockId: flockId,
        email: memberEmail,
        collectionId: 'tasks',
        onPressed: true,
      ),
      task: true,
      flockId: flockId,
      email: memberEmail,
      database: database,
      dialogTitle: 'Task',
      title: "$title's Tasks",
      textboxTitle: 'Task Name',
    );
  }
}
