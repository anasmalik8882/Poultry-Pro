import '../../data/data_sources/local/database_service.dart';
import 'package:flutter/material.dart';
import '../widgets/finished_list.dart';
import '../widgets/ongoing_list.dart';
import 'global_management.dart';

class TeamScreen extends StatelessWidget {
  final String title, id;
  const TeamScreen({super.key, required this.title, required this.id});

  @override
  Widget build(BuildContext context) {
    FlockDatabase database = FlockDatabase('teamMembers', member: true);
    return GlobalManagement(
      id: id,
      member: true,
      database: database,
      title: "$title's Team",
      dialogTitle: 'Team Member',
      textboxTitle: 'Member Name',
      ongoing: OngoingList(
          collectionId: 'teamMembers',
          id: id,
          titleText: 'Team Member',
          member: true),
      finished: FinishedList(collectionId: 'teamMembers', id: id, member: true),
    );
  }
}
