import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseModel {
  final String id;
  final bool sell;
  final int payment;
  final String item;
  final String description;
  final Timestamp timestamp;

  ExpenseModel( 
      {required this.id,
      required this.sell,
      required this.item,
      required this.payment,
      required this.timestamp,
      required this.description});
}
