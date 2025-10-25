import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../management/database_services.dart';
import 'package:flutter/material.dart';
import '../management/todo_model.dart';
import '../helper/helper.dart';

class PendingWidget extends StatefulWidget {
  const PendingWidget({super.key});

  @override
  State<PendingWidget> createState() => _PendingWidgetState();
}

class _PendingWidgetState extends State<PendingWidget> {
  User? user = FirebaseAuth.instance.currentUser;
  late String uid;

  final DatabaseServices _databaseService = DatabaseServices();

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser!.uid;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Todo>>(
        stream: _databaseService.todos,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<Todo>? todos = snapshot.data;
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todos!.length,
              itemBuilder: (context, index) {
                Todo todo = todos[index];
                DateTime dateTime = todo.timestamp.toDate();
                return Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Slidable(
                    endActionPane:
                        ActionPane(motion: const DrawerMotion(), children: [
                      SlidableAction(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        label: 'Mark as done',
                        icon: Icons.done,
                        onPressed: (context) {
                          _databaseService.updateTodoStatus(todo.id, true);
                      })
                    ]),
                    startActionPane:
                        ActionPane(motion: const ScrollMotion(), children: [
                          SlidableAction(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.white,
                        label: 'Edit',
                        icon: Icons.edit,
                        onPressed: (context) {
                          _showTaskDialog(context, todo: todo);
                      }),
                      SlidableAction(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        label: 'Delete',
                        icon: Icons.delete,
                        onPressed: (context) async{
                          await _databaseService.deleteTodoTask(todo.id);
                      })
                        ]),
                    key: ValueKey(todo.id),
                    child: ListTile(
                      title: Text(
                        todo.title,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(todo.description),
                      trailing: Text(
                        '${dateTime.day}/${dateTime.month}/${dateTime.year}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        });
  }
  _showTaskDialog(context, {Todo? todo}) {
    final TextEditingController titleController =
        TextEditingController(text: todo?.title);
    final TextEditingController descriptionController =
        TextEditingController(text: todo?.description);
    final DatabaseServices databaseService = DatabaseServices();
    
  bool titleValidate = false;
  bool descriptionValidate = false;

    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.white,
            title: Text(todo == null ? 'Add Task' : 'Update Task',
                style: const TextStyle(fontWeight: FontWeight.w500)),
            content: SingleChildScrollView(
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    textBox('Title', titleController,
                        errorText: "Title can't be empty",
                        type: TextInputType.text,
                        validate: titleValidate),
                    const SizedBox(height: 10),
                    textBox('Description', descriptionController,
                        errorText: "Description can't be empty",
                        type: TextInputType.text,
                        validate: descriptionValidate),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel')),
              TextButton(
                  onPressed: () async {
                    if (titleController.text.isEmpty ||
                        descriptionController.text.isEmpty) {
                          if (titleController.text.isEmpty) {
                            setState(() {
                              titleValidate = true;
                            });
                          }
                          if (descriptionController.text.isEmpty) {
                            setState(() {
                              descriptionValidate = true;
                            });
                          }
                    } else {
                      if (todo == null) {
                        await databaseService.addTodoTask(
                            titleController.text, descriptionController.text);
                      } else {
                        await databaseService.updateTodoTask(todo.id,
                            titleController.text, descriptionController.text);
                      }
                    // ignore: use_build_context_synchronously
                    Navigator.pop(context);
                    }
                  },
                  child: Text(todo == null ? 'Add' : 'Update'))
            ],
          );
        });
  }
}
