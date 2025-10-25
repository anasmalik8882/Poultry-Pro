import 'package:flutter/material.dart';
import '../helper/helper.dart';
import '../widgets/completed_widget.dart';
import '../widgets/pending_widget.dart';
import 'database_services.dart';
import 'todo_model.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  int _buttonIndex = 0;
  final widgets = [
    //Pending Task Widget
    const PendingWidget(),
    //Completed Task Widget
    const CompletedWidget(),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Management'),
        ),
        body: ListView(
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _headerWidget(0, 'Pending', 0),
                _headerWidget(1, 'Completed', 1)
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            widgets[_buttonIndex]
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            _showTaskDialog(context);
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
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

  _headerWidget(int index, String status, colorIndex) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        setState(() {
          _buttonIndex = index;
        });
      },
      child: Container(
        height: 50,
        width: MediaQuery.of(context).size.width * 0.4,
        decoration: BoxDecoration(
            color: colorIndex == 0
                ? _buttonIndex == 0
                    ? Colors.indigo
                    : Colors.white
                : _buttonIndex == 0
                    ? Colors.white
                    : Colors.indigo,
            borderRadius: BorderRadius.circular(10)),
        child: Center(
          child: Text(
            status,
            style: TextStyle(
                fontSize: colorIndex == 0 ? _buttonIndex == 0 ? 16 : 14 : _buttonIndex == 0 ? 14 : 16,
                fontWeight: FontWeight.w500,
                color: colorIndex == 0
                    ? _buttonIndex == 0
                        ? Colors.white
                        : Colors.black38
                    : _buttonIndex == 0
                        ? Colors.black38
                        : Colors.white),
          ),
        ),
      ),
    );
  }
}
