import 'package:cloud_firestore/cloud_firestore.dart';

class DataModel {
  final String id;
  final String title;
  final String? email;
  final String? phone;
  final bool completed;
  final String? flockId;
  final Timestamp? deadline;
  final String description;
  final Timestamp timestamp;

  DataModel(
      {
      this.email,
      this.phone,
      this.flockId,
      this.deadline,
      required this.id,
      required this.title,
      required this.completed,
      required this.timestamp,
      required this.description});
}
