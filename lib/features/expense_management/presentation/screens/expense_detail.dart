import '../../../static_info/presentation/widgets/custom_textbox.dart';
import '../controllers/expense_controller.dart';
import '../../data/local/database_service.dart';
import '../../data/models/expense_model.dart';
import '../widgets/expenses_list.dart';
import 'package:flutter/material.dart';
import '../widgets/expense_box.dart';
import 'package:get/get.dart';

final ExpenseController expenseController = Get.put(ExpenseController());

class ExpenseDetail extends StatelessWidget {
  final String docId, title;
  const ExpenseDetail({super.key, required this.docId, required this.title});

  ExpenseDatabase get database => ExpenseDatabase('expenses');

  ExpenseDatabase get budgetDatabase => ExpenseDatabase('flockBudget');

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 0), () {
      expenseController.expenseCalculator(docId);
    });

    poper() {
      Navigator.pop(context);
    }

    budgetDialog() {
      final TextEditingController budgetController = TextEditingController();
      showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: const Text('Flock Budget',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              content: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() {
                      return CustomTextBox(
                          hint: 'Flock Budget',
                          controller: budgetController,
                          errorText: "Flock Budget can't be empty",
                          type: TextInputType.phone,
                          validate: expenseController.budgetValidate.value);
                    })
                  ],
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
                      if (budgetController.text.isEmpty) {
                        expenseController
                            .budgetValidator(budgetController.text.isEmpty);
                      } else {
                        await budgetDatabase.setBudget(
                            int.parse(budgetController.text), docId);
                        expenseController.expenseCalculator(docId);
                        poper();
                      }
                    },
                    child: Text(
                        expenseController.budget.value == 0 ? 'Add' : 'Update'))
              ],
            );
          });
    }

    showTaskDialog({ExpenseModel? todo}) {
      final TextEditingController itemController =
          TextEditingController(text: todo?.item);
      final TextEditingController descriptionController =
          TextEditingController(text: todo?.description);
      final TextEditingController paymentController =
          TextEditingController(text: todo?.payment.toString());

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
                            controller: itemController,
                            errorText: "Item Name can't be empty",
                            type: TextInputType.text,
                            validate: expenseController.itemValidate.value);
                      }),
                      const SizedBox(height: 10),
                      Obx(() {
                        return CustomTextBox(
                            hint: 'Description',
                            controller: descriptionController,
                            errorText: "Description can't be empty",
                            type: TextInputType.text,
                            validate:
                                expenseController.descriptionValidate.value);
                      }),
                      const SizedBox(height: 10),
                      Obx(() {
                        return CustomTextBox(
                            hint: 'Payment',
                            controller: paymentController,
                            errorText: "Payment can't be empty",
                            type: TextInputType.number,
                            validate: expenseController.paymentValidate.value);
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
                          itemController.text.isEmpty) {
                        expenseController.textboxValidator(
                            itemController.text.isEmpty,
                            paymentController.text.isEmpty,
                            descriptionController.text.isEmpty);
                      } else {
                        expenseController.textboxValidator(
                            itemController.text.isEmpty,
                            paymentController.text.isEmpty,
                            descriptionController.text.isEmpty);

                        await database.addExpense(
                            id: docId,
                            item: itemController.text,
                            isSell: expenseController.isSell.value,
                            description: descriptionController.text,
                            payment: int.tryParse(paymentController.text)!);

                        expenseController.expenseCalculator(docId);
                        poper();
                      }
                    },
                    child: const Text('Add'))
              ],
            );
          });
    }

    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: Text("$title's Expenses"),
          ),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  children: [
                    const SizedBox(height: 10),
                    Obx(() {
                      return Text(
                        expenseController.remainigBalance.value.toString(),
                        style: const TextStyle(
                            fontSize: 25, fontWeight: FontWeight.bold),
                      );
                    }),
                    const Text('Remaining Budget'),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: Obx(
                          () {
                            return ExpenseBox(
                              color: Colors.green,
                              title: 'Budget',
                              balance:
                                  expenseController.budget.value.toString(),
                              icon: Icons.attach_money,
                              onPressed: () {
                                budgetDialog();
                              },
                            );
                          },
                        )),
                        Expanded(child: Obx(
                          () {
                            return ExpenseBox(
                                color: expenseController.expenseBoxColor(),
                                title: expenseController.expenseOrProfit(),
                                balance:
                                    expenseController.expense.value.toString(),
                                icon: Icons.arrow_downward);
                          },
                        )),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 20),
                // Display Expenses List
                ExpensesList(docId: docId)
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              showTaskDialog();
            },
            child: const Icon(Icons.add),
          )),
    );
  }
}
