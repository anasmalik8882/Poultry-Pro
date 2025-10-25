import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/data_model.dart';

class FlockDatabase {
  final String collectionId;
  final bool member, task;
  FlockDatabase(this.collectionId, {this.member = false, this.task = false});
  late CollectionReference databaseCollection =
      FirebaseFirestore.instance.collection(collectionId);
  User? user = FirebaseAuth.instance.currentUser;

  final DateTime dateTime = DateTime.now();

  // Add Flock
  Future<DocumentReference> addFlock(String title, String description) async {
    return await databaseCollection.add({
      'title': title,
      'uid': user!.uid,
      'completed': false,
      'description': description,
      'createdAt': FieldValue.serverTimestamp()
    });
  }

  // Add Flock
  Future<DocumentReference> addTask(
      {required String title,
      required String email,
      required String flockId,
      required DateTime deadline,
      required String description}) async {
    return await databaseCollection.add({
      'title': title,
      'email': email,
      'uid': user!.uid,
      'flockId': flockId,
      'completed': false,
      'deadline': deadline,
      'description': description,
      'createdAt': FieldValue.serverTimestamp()
    });
  }

  // set Member
  Future setMember(
      {required String docId,
      required String title,
      required String email,
      required String phone,
      required String flockId,
      required String description}) async {
    return await databaseCollection.doc(docId).set({
      'title': title,
      'email': email,
      'phone': phone,
      'uid': user!.uid,
      'completed': false,
      'flockId': flockId,
      'description': description,
      'createdAt': FieldValue.serverTimestamp()
    });
  }

  // Update Flock
  Future<void> updateFlock(String id, String title, String description) async {
    return await databaseCollection.doc(id).update({
      'title': title,
      'description': description,
    });
  }

  // Update Task
  Future<void> updateTask(
      String id, String title, String description, DateTime deadline) async {
    return await databaseCollection.doc(id).update({
      'title': title,
      'deadline': deadline,
      'description': description,
    });
  }

  // Update Status
  Future<void> updateStatus(String id, bool completed) async {
    return await databaseCollection.doc(id).update({'completed': completed});
  }

  // Delete Task
  Future<void> deleteTask(String id) async {
    return await databaseCollection.doc(id).delete();
  }

  // Get Ongoing Tasks
  ongoingTasks(email, flockId) {
    return databaseCollection
        .where('email', isEqualTo: email)
        .where('flockId', isEqualTo: flockId)
        .where('completed', isEqualTo: false)
        .snapshots()
        .map((_tasksLIstFromSnapShot));
  }

  // Get Finished Tasks
  finishedTasks(email, flockId) {
    return databaseCollection
        .where('email', isEqualTo: email)
        .where('flockId', isEqualTo: flockId)
        .where('completed', isEqualTo: true)
        .snapshots()
        .map((_tasksLIstFromSnapShot));
  }

  // Get Ongoing Members
  ongoingMembers(flockId) {
    return databaseCollection
        .where('uid', isEqualTo: user!.uid)
        .where('flockId', isEqualTo: flockId)
        .where('completed', isEqualTo: false)
        .snapshots()
        .map((memberLIstFromSnapShot));
  }

  // Get Finished Members
  finishedMembers(flockId) {
    return databaseCollection
        .where('uid', isEqualTo: user!.uid)
        .where('flockId', isEqualTo: flockId)
        .where('completed', isEqualTo: true)
        .snapshots()
        .map((memberLIstFromSnapShot));
  }

  // Get Pending Flocks
  Stream<List<DataModel>> get ongoingFlocks {
    return databaseCollection
        .where('uid', isEqualTo: user!.uid)
        .where('completed', isEqualTo: false)
        .snapshots()
        .map((_flockLIstFromSnapShot));
  }

  // Get Completed Flocks
  Stream<List<DataModel>> get finishedFlocks {
    return databaseCollection
        .where('uid', isEqualTo: user!.uid)
        .where('completed', isEqualTo: true)
        .snapshots()
        .map((_flockLIstFromSnapShot));
  }

  // Get Pending Shared Tasks
  Stream<List<DataModel>> get ongoingSharedTasks {
    return databaseCollection
        .where('completed', isEqualTo: false)
        .where('email', isEqualTo: user!.email)
        .snapshots()
        .map((_tasksLIstFromSnapShot));
  }

  // Get Completed Shared Tasks
  Stream<List<DataModel>> get finishedSharedTasks {
    return databaseCollection
        .where('completed', isEqualTo: true)
        .where('email', isEqualTo: user!.email)
        .snapshots()
        .map((_tasksLIstFromSnapShot));
  }

  // Fetch Flock List from Database
  List<DataModel> _flockLIstFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return DataModel(
        id: doc.id,
        title: doc['title'] ?? '',
        timestamp: doc['createdAt'] ?? '',
        completed: doc['completed'] ?? false,
        description: doc['description'] ?? '',
      );
    }).toList();
  }

  // Fetch Member List from Database
  List<DataModel> memberLIstFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return DataModel(
        id: doc.id,
        title: doc['title'] ?? '',
        email: doc['email'] ?? '',
        phone: doc['phone'] ?? '',
        flockId: doc['flockId'] ?? '',
        timestamp: doc['createdAt'] ?? '',
        completed: doc['completed'] ?? false,
        description: doc['description'] ?? '',
      );
    }).toList();
  }

  // Fetch Task List from Database
  List<DataModel> _tasksLIstFromSnapShot(QuerySnapshot snapshot) {
    return snapshot.docs.map((doc) {
      return DataModel(
          id: doc.id,
          title: doc['title'] ?? '',
          timestamp: doc['createdAt'] ?? '',
          completed: doc['completed'] ?? false,
          description: doc['description'] ?? '',
          deadline: doc['deadline'] ?? dateTime);
    }).toList();
  }
}
