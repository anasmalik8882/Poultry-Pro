import 'package:get/get.dart';

class Message {
  RxBool isSelected;
  final String text;
  final DateTime date;
  final bool isSentByMe;

  Message(
      {required this.text,
      required this.date,
      required this.isSentByMe,
      bool isSelected = false,
      }) : isSelected = RxBool(isSelected);

  // Convert a Message object to JSON
  Map<String, dynamic> toJson() => {
        'text': text,
        'isSentByMe': isSentByMe,
        'date': date.toIso8601String(),
      };

  // Convert JSON to a Message object
  factory Message.fromJson(Map<String, dynamic> json) => Message(
        text: json['text'],
        isSentByMe: json['isSentByMe'],
        date: DateTime.parse(json['date']),
      );
}
