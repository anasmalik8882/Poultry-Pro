import '../../../static_info/presentation/widgets/custom_textbox.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../controllers/expense_list_controller.dart';
import '../controllers/expense_controller.dart';
import '../../data/local/database_service.dart';
import '../../data/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final ExpenseController expenseController = Get.put(ExpenseController());
final ExpenseListController expenseListController =
    Get.put(ExpenseListController());

class ExpensesList extends StatelessWidget {
  final String docId;
  const ExpensesList({super.key, required this.docId});

  ExpenseDatabase get database => ExpenseDatabase('expenses');

  @override
  Widget build(BuildContext context) {
    showTaskDialog({ExpenseModel? todo}) {
      TextEditingController titleController =
          TextEditingController(text: todo?.item);
      TextEditingController descriptionController =
          TextEditingController(text: todo?.description);
      TextEditingController paymentController =
          TextEditingController(text: todo?.payment.toString());

      poper() {
        Navigator.pop(context);
      }

      showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: const Text('Item Details',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    children: [
                      Obx(() {
                        return CustomTextBox(
                            hint: 'Item Name',
                            controller: titleController,
                            errorText: "Item Name can't be empty",
                            type: TextInputType.text,
                            validate: expenseListController.itemValidate.value);
                      }),
                      const SizedBox(height: 10),
                      Obx(() {
                        return CustomTextBox(
                            hint: 'Description',
                            controller: descriptionController,
                            errorText: "Description can't be empty",
                            type: TextInputType.text,
                            validate: expenseListController
                                .descriptionValidate.value);
                      }),
                      const SizedBox(height: 10),
                      Obx(() {
                        return CustomTextBox(
                            hint: 'Payment',
                            controller: paymentController,
                            errorText: "Payment can't be empty",
                            type: TextInputType.number,
                            validate:
                                expenseListController.paymentValidate.value);
                      }),
                      Obx(() {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Radio(
                                  value: expenseController.options[0],
                                  groupValue:
                                      expenseController.radioOption.value,
                                  onChanged: (value) {
                                    expenseController.radioOption.value =
                                        value.toString();
                                    expenseController.isSell.value = false;
                                  }),
                              const Text('Buy', style: TextStyle(fontSize: 16)),
                              const SizedBox(width: 20),
                              Radio(
                                  value: expenseController.options[1],
                                  groupValue:
                                      expenseController.radioOption.value,
                                  onChanged: (value) {
                                    expenseController.radioOption.value =
                                        value.toString();
                                    expenseController.isSell.value = true;
                                  }),
                              const Text('Sell', style: TextStyle(fontSize: 16))
                            ],
                          ),
                        );
                      })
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
                      if (descriptionController.text.isEmpty ||
                          titleController.text.isEmpty ||
                          paymentController.text.isEmpty) {
                        expenseListController.textboxValidator(
                            titleController.text.isEmpty,
                            paymentController.text.isEmpty,
                            descriptionController.text.isEmpty);
                      } else {
                        expenseListController.textboxValidator(
                            titleController.text.isEmpty,
                            paymentController.text.isEmpty,
                            descriptionController.text.isEmpty);

                        await database.updateExpense(
                            id: todo!.id,
                            item: titleController.text,
                            isSell: expenseController.isSell.value,
                            description: descriptionController.text,
                            payment: int.tryParse(paymentController.text)!);
                        expenseController.expenseCalculator(docId);
                        poper();
                      }
                    },
                    child: const Text('Update'))
              ],
            );
          });
    }

    return StreamBuilder<List<ExpenseModel>>(
        stream: expense,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<ExpenseModel>? todos = snapshot.data;
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todos!.length,
              itemBuilder: (context, index) {
                ExpenseModel todo = todos[index];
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
                          backgroundColor: Colors.amber,
                          foregroundColor: Colors.white,
                          label: 'Edit',
                          icon: Icons.edit,
                          onPressed: (context) {
                            showTaskDialog(todo: todo);
                          })
                    ]),
                    startActionPane:
                        ActionPane(motion: const ScrollMotion(), children: [
                      SlidableAction(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          label: 'Delete',
                          icon: Icons.delete,
                          onPressed: (context) async {
                            await database.deleteTask(todo.id);
                          })
                    ]),
                    key: ValueKey(todo.id),
                    child: ListTile(
                      title: Text(
                        todo.item,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(todo.description),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            'Price: ${todo.payment}',
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w900),
                          ),
                          Text(
                            '${dateTime.day}/${dateTime.month}/${dateTime.year}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          )
                        ],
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

  Stream<List<ExpenseModel>> get expense {
    return FirebaseFirestore.instance
        .collection('expenses')
        .where('flockId', isEqualTo: docId)
        .snapshots()
        .map((_expenseLIstFromSnapShot));
  }

  List<ExpenseModel> _expenseLIstFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return ExpenseModel(
        id: doc.id,
        item: doc['item'] ?? '',
        sell: doc['sell'] ?? false,
        payment: doc['payment'] ?? 0,
        timestamp: doc['createdAt'] ?? '',
        description: doc['description'] ?? '',
      );
    }).toList();
  }
}
