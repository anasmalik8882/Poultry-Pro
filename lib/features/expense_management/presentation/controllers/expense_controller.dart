import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExpenseController extends GetxController {

  RxBool itemValidate = false.obs;
  RxBool budgetValidate = false.obs;
  RxBool paymentValidate = false.obs;
  RxBool descriptionValidate = false.obs;

  RxBool isSell = false.obs;

  RxInt budget = 0.obs;
  RxInt expense = 0.obs;
  RxInt remainigBalance = 0.obs;

  RxList<String> options = ['Buy', 'Sell'].obs;
  RxString radioOption = 'Buy'.obs;

  textboxValidator(item, payment, description) {
    itemValidate.value = item;
    paymentValidate.value = payment;
    descriptionValidate.value = description;
  }

  budgetValidator(value) {
    budgetValidate.value = value;
  }

  expenseCalculator(docId) async {
    final doc = await FirebaseFirestore.instance
        .collection('flockBudget')
        .doc(docId)
        .get();
    if (doc.exists) {
      budget.value = doc['budget'] ?? 0;
    } else {
      budget.value = 0;
    }

    await FirebaseFirestore.instance
        .collection('expenses')
        .where('flockId', isEqualTo: docId)
        .get()
        .then((value) {
      expense.value = 0;

      for (var element in value.docs) {
        var payment = element['payment'];

        if (element['sell']) {
          if (payment is int) {
            expense.value += payment;
          } else if (payment is double) {
            expense.value += payment.toInt();
          } else if (payment is String) {
            expense.value += int.tryParse(payment) ?? 0;
          }
        } else {
          if (payment is int) {
            expense.value -= payment;
          } else if (payment is double) {
            expense.value -= payment.toInt();
          } else if (payment is String) {
            expense.value -= int.tryParse(payment) ?? 0;
          }
        }
      }
    });
    remainigBalance.value = budget.value + expense.value;
  }

  expenseBoxColor() {
    if (expense.value < 0) {
      return Colors.redAccent;
    } else if (expense.value == 0) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  expenseOrProfit() {
    if (expense.value < 0) {
      return 'Expense';
    } else if (expense.value == 0) {
      return 'Expense/Profit';
    } else {
      return 'Profit';
    }
  }
}
