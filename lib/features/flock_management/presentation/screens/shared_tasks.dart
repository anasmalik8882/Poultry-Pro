import '../../data/data_sources/local/database_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../widgets/finished_list.dart';
import '../widgets/ongoing_list.dart';
import 'global_management.dart';

class SharedTasks extends StatelessWidget {
  const SharedTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalManagement(
      isOwner: false,
      database: database,
      title: 'Your Tasks',
      dialogTitle: 'Tasks',
      textboxTitle: 'Tasks Name',
      ongoing: OngoingList(
        email: email,
        isOwner: false,
        collectionId: 'tasks',
        titleText: 'Your Tasks',
      ),
      finished:
          FinishedList(isOwner: false, collectionId: 'tasks', email: email,
        onPressed: true,),
    );
  }

  FlockDatabase get database => FlockDatabase('tasks');
  String? get email => FirebaseAuth.instance.currentUser!.email;
}
