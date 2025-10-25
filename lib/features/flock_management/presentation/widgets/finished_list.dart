import '../../../expense_management/presentation/screens/expense_detail.dart';
import '../../data/data_sources/local/database_service.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../../core/utils/page_transition.dart';
import '../../data/models/data_model.dart';
import 'package:flutter/material.dart';
import '../screens/task_detail.dart';

class FinishedList extends StatelessWidget {
  final String collectionId;
  final String? id, email, flockId;
  final bool isOwner, onPressed, member;
  const FinishedList(
      {this.id,
      super.key,
      this.email,
      this.flockId,
      this.member = false,
      this.isOwner = true,
      this.onPressed = false,
      required this.collectionId});

  @override
  Widget build(BuildContext context) {
    final FlockDatabase databaseService = FlockDatabase(collectionId);
    
    return StreamBuilder<List<DataModel>>(
        stream: isOwner
            ? member
                ? databaseService.finishedMembers(id)
                : collectionId == 'flocks'
                    ? databaseService.finishedFlocks
                    : databaseService.finishedTasks(email, flockId)
            : databaseService.finishedSharedTasks,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<DataModel>? todos = snapshot.data;
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todos!.length,
              itemBuilder: (context, index) {
                DataModel todo = todos[index];
                DateTime dateTime = todo.timestamp.toDate();
                return Container(
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10)),
                    child: Slidable(
                      endActionPane: isOwner
                          ? ActionPane(motion: const ScrollMotion(), children: [
                              SlidableAction(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  label: 'Delete',
                                  icon: Icons.delete,
                                  onPressed: (context) async {
                                    await databaseService.deleteTask(todo.id);
                                  })
                            ])
                          : null,
                      key: ValueKey(todo.id),
                      child: ListTile(
                        onTap: onPressed
                            ? () {
                                Navigator.push(
                                    context,
                                    PageTransition(
                                        duration:
                                            const Duration(milliseconds: 600),
                                        reverseDuration:
                                            const Duration(milliseconds: 600),
                                        alignment: Alignment.bottomCenter,
                                        child: collectionId == 'tasks'
                                            ? TaskDetail(todo: todo, isOwner: isOwner)
                                            : ExpenseDetail(
                                                docId: todo.id,
                                                title: todo.title)));
                              }
                            : () {},
                        title: Text(
                          todo.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          todo.description,
                          style: const TextStyle(),
                        ),
                        trailing: Text(
                          '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ));
              },
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        });
  }
  List<String> get months => [
        'January',
        'Feburary',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ];
}
