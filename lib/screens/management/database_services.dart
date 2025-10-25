import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'todo_model.dart';

class DatabaseServices {
  final CollectionReference todoCollection =
      FirebaseFirestore.instance.collection('todos');
  User? user = FirebaseAuth.instance.currentUser;

  // Add Todo Task
  Future<DocumentReference> addTodoTask(
      String title, String description) async {
    return await todoCollection.add({
      'uid': user!.uid,
      'title': title,
      'description': description,
      'completed': false,
      'createdAt': FieldValue.serverTimestamp()
    });
  }

  // Update Todo Task
  Future<void> updateTodoTask(
      String id, String title, String description) async {
    final updateCollection =
        FirebaseFirestore.instance.collection('todos').doc(id);
    return await updateCollection.update({
      'title': title,
      'description': description,
    });
  }

  // Update Todo Status
  Future<void> updateTodoStatus(String id, bool completed) async {
    return await todoCollection.doc(id).update({'completed': completed});
  }

  // Delete Todo Task
  Future<void> deleteTodoTask(String id) async {
    return await todoCollection.doc(id).delete();
  }

  // Get Pending Tasks
  Stream<List<Todo>> get todos {
    return todoCollection
        .where('uid', isEqualTo: user!.uid)
        .where('completed', isEqualTo: false)
        .snapshots()
        .map((_todoLIstFromSnapShot));
  }

  // Get Completed Tasks
  Stream<List<Todo>> get completedtodos {
    return todoCollection
        .where('uid', isEqualTo: user!.uid)
        .where('completed', isEqualTo: true)
        .snapshots()
        .map((_todoLIstFromSnapShot));
  }

  List<Todo> _todoLIstFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return Todo(
          id: doc.id,
          title: doc['title'] ?? '',
          description: doc['description'] ?? '',
          completed: doc['completed'] ?? false,
          timestamp: doc['createdAt'] ?? '');
    }).toList();
  }
}
