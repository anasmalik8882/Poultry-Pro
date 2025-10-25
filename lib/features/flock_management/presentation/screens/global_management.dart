import '../../../static_info/presentation/widgets/custom_textbox.dart';
import '../../data/data_sources/local/database_service.dart';
import '../controllers/global_management_controller.dart';
import '../../data/models/data_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final GlobalManagementController globalManagementController =
    Get.put(GlobalManagementController());

class GlobalManagement extends StatelessWidget {
  final String title, dialogTitle, textboxTitle;
  final bool task, member, isOwner;
  final Widget ongoing, finished;
  final String? email, flockId;
  final FlockDatabase database;
  final String? id;

  const GlobalManagement(
      {this.id,
      super.key,
      this.email,
      this.flockId,
      this.task = false,
      required this.title,
      this.member = false,
      this.isOwner = true,
      required this.ongoing,
      required this.finished,
      required this.database,
      required this.dialogTitle,
      required this.textboxTitle});

  @override
  Widget build(BuildContext context) {
    List<Widget> widgets = [ongoing, finished];

    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: Text(title),
          ),
          body: ListView(
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _headerWidget(context, 0, 'Ongoing', 0),
                  _headerWidget(context, 1, 'Finished', 1)
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Obx(() {
                return widgets[globalManagementController.buttonIndex.value];
              })
            ],
          ),
          floatingActionButton: isOwner
              ? FloatingActionButton(
                  onPressed: () {
                    _showTaskDialog(context);
                  },
                  child: const Icon(Icons.add),
                )
              : const SizedBox()),
    );
  }

  // Dialog Box for adding and updating the Flocks
  _showTaskDialog(BuildContext context, {DataModel? todo}) {
    final brightness = Theme.of(context).brightness == Brightness.light;
    final bgColor = brightness
        ? Colors.white
        : Colors.grey[900];
    // Custom Data Time Picker
    showCustomDateTimePicker() {
      return showCupertinoModalPopup(
          context: context,
          builder: (context) => SizedBox(
                height: 250,
                child: CupertinoDatePicker(
                  backgroundColor: bgColor,
                  initialDateTime:
                      globalManagementController.selectedDateTime.value,
                  onDateTimeChanged: (value) {
                    globalManagementController.selectedDateTime.value = value;
                  },
                  use24hFormat: true,
                  mode: CupertinoDatePickerMode.dateAndTime,
                ),
              ));
    }

    poper() {
      Navigator.pop(context);
    }

    final TextEditingController descriptionController =
        TextEditingController(text: todo?.description);
    final TextEditingController titleController =
        TextEditingController(text: todo?.title);
    final TextEditingController emailController =
        TextEditingController(text: todo?.email);
    final TextEditingController phoneController =
        TextEditingController(text: todo?.phone);

    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: bgColor,
            title: Text(
                todo == null ? 'Add $dialogTitle' : 'Update $dialogTitle',
                style: const TextStyle(fontWeight: FontWeight.w500)),
            content: SingleChildScrollView(
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    Obx(() {
                      return CustomTextBox(
                          hint: textboxTitle,
                          controller: titleController,
                          errorText: "$textboxTitle can't be empty",
                          type: TextInputType.text,
                          validate:
                              globalManagementController.titleValidate.value);
                    }),
                    SizedBox(height: member ? 10 : 0),
                    member
                        ? Obx(() {
                            return CustomTextBox(
                                hint: 'Email',
                                controller: emailController,
                                errorText: "Email can't be empty",
                                type: TextInputType.emailAddress,
                                validate: globalManagementController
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
                                validate: globalManagementController
                                    .phoneValidate.value);
                          })
                        : const SizedBox(),
                    const SizedBox(height: 10),
                    Obx(() {
                      return CustomTextBox(
                          hint: 'Description',
                          controller: descriptionController,
                          errorText: "Description can't be empty",
                          type: TextInputType.text,
                          maxline: 3,
                          validate: globalManagementController
                              .descriptionValidate.value);
                    }),
                    task
                        ? Obx(
                            () {
                              return TextButton(
                                onPressed: showCustomDateTimePicker,
                                child: Text(
                                  'Deadline: ${globalManagementController.deadline()}',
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
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel')),
              TextButton(
                  onPressed: () async {
                    if (member) {
                      if (descriptionController.text.isEmpty ||
                          titleController.text.isEmpty ||
                          emailController.text.isEmpty ||
                          phoneController.text.isEmpty) {
                        globalManagementController.memberValidator(
                            titleController.text.isEmpty,
                            emailController.text.isEmpty,
                            phoneController.text.isEmpty,
                            descriptionController.text.isEmpty);
                      } else {
                        globalManagementController.memberValidator(
                            titleController.text.isEmpty,
                            emailController.text.isEmpty,
                            phoneController.text.isEmpty,
                            descriptionController.text.isEmpty);
                        await database.setMember(
                            docId: '${emailController.text}$id',
                            description: descriptionController.text,
                            title: titleController.text,
                            email: emailController.text,
                            phone: phoneController.text,
                            flockId: id!);

                        poper();
                      }
                    } else {
                      if (descriptionController.text.isEmpty ||
                          titleController.text.isEmpty) {
                        globalManagementController.taskValidator(
                            titleController.text.isEmpty,
                            descriptionController.text.isEmpty);
                      } else {
                        globalManagementController.taskValidator(
                            titleController.text.isEmpty,
                            descriptionController.text.isEmpty);

                        task
                            ? await database.addTask(
                                email: email!,
                                flockId: flockId!,
                                title: titleController.text,
                                description: descriptionController.text,
                                deadline: globalManagementController
                                    .selectedDateTime.value)
                            : await database.addFlock(titleController.text,
                                descriptionController.text);

                        poper();
                      }
                    }
                  },
                  child: const Text('Add'))
            ],
          );
        });
  }

  // header buttons Ongoing and Finished
  _headerWidget(context, int index, String status, colorIndex) {
    final brightness = Theme.of(context).brightness == Brightness.light;
    final themeColor = brightness
        ? Theme.of(context).primaryColor
        : Colors.grey[300];
    final otherColor = brightness ? Colors.white : Colors.grey;
    final textColor = brightness ? Colors.white : Colors.black;
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        globalManagementController.setButtonIndex(index);
      },
      child: Obx(() {
        return Container(
          height: 50,
          width: MediaQuery.of(context).size.width * 0.4,
          decoration: BoxDecoration(
              color: colorIndex == 0
                  ? globalManagementController.buttonIndex.value == 0
                      ? themeColor
                      : otherColor
                  : globalManagementController.buttonIndex.value == 0
                      ? otherColor
                      : themeColor,
              borderRadius: BorderRadius.circular(10)),
          child: Center(
            child: Text(
              status,
              style: TextStyle(
                  fontSize: colorIndex == 0
                      ? globalManagementController.buttonIndex.value == 0
                          ? 16
                          : 14
                      : globalManagementController.buttonIndex.value == 0
                          ? 14
                          : 16,
                  fontWeight: FontWeight.w500,
                  color: colorIndex == 0
                      ? globalManagementController.buttonIndex.value == 0
                          ? textColor
                          : Colors.black38
                      : globalManagementController.buttonIndex.value == 0
                          ? Colors.black38
                          : textColor),
            ),
          ),
        );
      }),
    );
  }
}
