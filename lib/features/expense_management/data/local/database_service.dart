import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ExpenseDatabase {
  final String collectionId;
  final bool member, task;
  ExpenseDatabase(this.collectionId, {this.member = false, this.task = false});
  late CollectionReference databaseCollection =
      FirebaseFirestore.instance.collection(collectionId);
  User? user = FirebaseAuth.instance.currentUser;

  final DateTime dateTime = DateTime.now();

  // set Budget
  Future setBudget(int budget, String id) async {
    return await databaseCollection
        .doc(id)
        .set({'uid': user!.uid, 'budget': budget});
  }

  // Add Expense
  Future addExpense(
      {required String id,
      required String item,
      required int payment,
      required bool isSell,
      required String description}) async {
    return await databaseCollection.add({
      'item': item,
      'flockId': id,
      'sell': isSell,
      'uid': user!.uid,
      'payment': payment,
      'description': description,
      'createdAt': FieldValue.serverTimestamp()
    });
  }

  // Update Expense
  Future<void> updateExpense({
    required String id,
    required int payment,
    required bool isSell,
    required String item,
    required String description,
  }) async {
    return await databaseCollection.doc(id).update({
      'item': item,
      'sell': isSell,
      'payment': payment,
      'description': description,
    });
  }

  // Delete Expense
  Future<void> deleteTask(String id) async {
    return await databaseCollection.doc(id).delete();
  }
}
