import '../../../expense_management/presentation/screens/expense_detail.dart';
import '../../../static_info/presentation/widgets/custom_textbox.dart';
import '../../data/data_sources/local/database_service.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../data/data_sources/notification_api.dart';
import '../../../../core/utils/page_transition.dart';
import '../controllers/ongoing_list_contoller.dart';
import '../../data/models/data_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../screens/tasks_screen.dart';
import '../screens/task_detail.dart';
import '../screens/team_screen.dart';
import 'package:get/get.dart';

final OngoingListController ongoingListController =
    Get.put(OngoingListController());

class OngoingList extends StatelessWidget {
  final String? id, email, flockId, phone;
  final String collectionId, titleText;
  final bool member, isOwner, isExpanse;

  const OngoingList(
      {this.id,
      super.key,
      this.email,
      this.flockId,
      this.member = false,
      this.isOwner = true,
      this.isExpanse = false,
      required this.titleText,
      required this.collectionId, this.phone});

  @override
  Widget build(BuildContext context) {
    final FlockDatabase databaseService =
        FlockDatabase(collectionId, member: member);
    final brightness = Theme.of(context).brightness == Brightness.light;
    final bgColor = brightness
        ? Colors.grey[300]
        : Colors.grey[900];

    // Custom Data Time Picker
    showCustomDateTimePicker() {
      return showCupertinoModalPopup(
          context: context,
          builder: (context) => SizedBox(
                height: 250,
                child: CupertinoDatePicker(
                  backgroundColor: bgColor,
                  initialDateTime: ongoingListController.selectedDateTime.value,
                  onDateTimeChanged: (value) {
                    ongoingListController.selectedDateTime.value = value;
                  },
                  use24hFormat: true,
                  mode: CupertinoDatePickerMode.dateAndTime,
                ),
              ));
    }

    showTaskDialog({DataModel? todo}) {
      poper() {
        Navigator.pop(context);
      }

      final TextEditingController titleController =
          TextEditingController(text: todo?.title);
      final TextEditingController descriptionController =
          TextEditingController(text: todo?.description);
      final FlockDatabase databaseService = FlockDatabase(collectionId);

      final TextEditingController emailController =
          TextEditingController(text: todo?.email);
      final TextEditingController phoneController =
          TextEditingController(text: todo?.phone);

      if (collectionId == 'tasks') {
        ongoingListController.selectedDateTime.value = todo!.deadline!.toDate();
      }

      showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: bgColor,
              title: Text('Update $titleText ',
                  style: const TextStyle(fontWeight: FontWeight.w500)),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    children: [
                      Obx(() {
                        return CustomTextBox(
                            hint: titleText == 'Flock'
                                ? '$titleText Name'
                                : titleText,
                            controller: titleController,
                            errorText: "$titleText can't be empty",
                            type: TextInputType.text,
                            validate:
                                ongoingListController.titleValidate.value);
                      }),
                      const SizedBox(height: 10),
                      SizedBox(height: member ? 10 : 0),
                      member
                          ? Obx(() {
                              return CustomTextBox(
                                  hint: 'Email',
                                  controller: emailController,
                                  errorText: "Email can't be empty",
                                  type: TextInputType.emailAddress,
                                  validate: ongoingListController
                                      .emailValidate.value);
                            })
                          : const SizedBox(),
                      SizedBox(height: member ? 10 : 0),
                      member
                          ? Obx(() {
                              return CustomTextBox(
                                  hint: 'Phone Number',
                                  controller: phoneController,
                                  errorText: "Description can't be empty",
                                  type: TextInputType.phone,
                                  validate: ongoingListController
                                      .phoneValidate.value);
                            })
                          : const SizedBox(),
                      Obx(() {
                        return CustomTextBox(
                            hint: 'Description',
                            controller: descriptionController,
                            errorText: "Description can't be empty",
                            type: TextInputType.text,
                            validate: ongoingListController
                                .descriptionValidate.value);
                      }),
                      collectionId == 'tasks'
                          ? Obx(
                              () {
                                return TextButton(
                                  onPressed: showCustomDateTimePicker,
                                  child: Text(
                                    'Deadline: ${ongoingListController.deadline()}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                );
                              },
                            )
                          : const SizedBox()
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      poper();
                    },
                    child: const Text('Cancel')),
                TextButton(
                    onPressed: () async {
                      if (member) {
                        if (descriptionController.text.isEmpty ||
                            titleController.text.isEmpty ||
                            emailController.text.isEmpty ||
                            phoneController.text.isEmpty) {
                          ongoingListController.memberVAlidator(
                              titleController.text.isEmpty,
                              emailController.text.isEmpty,
                              phoneController.text.isEmpty,
                              descriptionController.text.isEmpty);
                        } else {
                          ongoingListController.memberVAlidator(
                              titleController.text.isEmpty,
                              emailController.text.isEmpty,
                              phoneController.text.isEmpty,
                              descriptionController.text.isEmpty);

                          await databaseService.setMember(
                              flockId: id!,
                              docId: '${emailController.text}$id',
                              title: titleController.text,
                              email: emailController.text,
                              phone: phoneController.text,
                              description: descriptionController.text);

                          poper();
                        }
                      } else {
                        if (descriptionController.text.isEmpty ||
                            titleController.text.isEmpty) {
                          ongoingListController.textboxValidator(
                              titleController.text.isEmpty,
                              descriptionController.text.isEmpty);
                        } else {
                          ongoingListController.textboxValidator(
                              titleController.text.isEmpty,
                              descriptionController.text.isEmpty);

                          // Upadating Tasks and Flock with condition
                          collectionId == 'tasks'
                              ? await databaseService.updateTask(
                                  todo!.id,
                                  titleController.text,
                                  descriptionController.text,
                                  ongoingListController.selectedDateTime.value)
                              : await databaseService.updateFlock(
                                  todo!.id,
                                  titleController.text,
                                  descriptionController.text,
                                );

                          poper();
                        }
                      }
                    },
                    child: const Text('Update'))
              ],
            );
          });
    }

    return StreamBuilder<List<DataModel>>(
        stream: isOwner
            ? member
                ? databaseService.ongoingMembers(id)
                : collectionId == 'flocks'
                    ? databaseService.ongoingFlocks
                    : databaseService.ongoingTasks(email, flockId)
            : databaseService.ongoingSharedTasks,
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
                DateTime deadline = DateTime.now();
                // deadline will be null for members and flocks
                // deadline will only fetch for tasks
                if (todo.deadline != null) {
                  deadline = todo.deadline!.toDate();
                  if (isOwner == false) {
                    NotificationApi.showScheduledNotification(
                        id: index,
                        title: todo.title,
                        body: todo.description,
                        payload: 'Its Payload',
                        scheduledTime: deadline);
                  }
                }
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Slidable(
                    endActionPane:
                        ActionPane(motion: const DrawerMotion(), children: [
                      SlidableAction(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          label: 'Mark as done',
                          icon: Icons.done,
                          onPressed: (context) {
                            databaseService.updateStatus(todo.id, true);
                          })
                    ]),
                    startActionPane: isOwner
                        ? ActionPane(motion: const ScrollMotion(), children: [
                            SlidableAction(
                                backgroundColor: Colors.amber,
                                foregroundColor: Colors.white,
                                label: 'Edit',
                                icon: Icons.edit,
                                onPressed: (context) {
                                  showTaskDialog(todo: todo);
                                }),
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
                      onTap: () {
                        Navigator.push(
                            context,
                            PageTransition(
                                duration: const Duration(milliseconds: 600),
                                reverseDuration:
                                    const Duration(milliseconds: 600),
                                alignment: Alignment.bottomCenter,
                                child: isExpanse
                                    ? ExpenseDetail(
                                        docId: todo.id, title: todo.title)
                                    : collectionId == 'flocks'
                                        ? TeamScreen(
                                            title: todo.title, id: todo.id)
                                        : member
                                            ? TasksScreen(
                                                title: todo.title,
                                                flockId: todo.flockId!,
                                                memberEmail: todo.email!,
                                                phoneNumber: todo.phone!)
                                            : TaskDetail(
                                                isOwner: isOwner,
                                                todo: todo, phone: phone!,
                                              )));
                      },
                      title: Text(
                        todo.title,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(todo.description),
                      trailing: collectionId == 'tasks'
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                const Text(
                                  'Task Deadline.',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                                Text(
                                  '${months[deadline.month - 1]} ${deadline.day}, ${deadline.year} - ${deadline.hour}:${deadline.minute}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            )
                          : Text(
                              '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year} - ${dateTime.hour}:${dateTime.minute}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center(child: CircularProgressIndicator());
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
