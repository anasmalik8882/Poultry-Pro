import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../data/model/message.dart';
import 'package:get/get.dart';
import 'dart:convert';

class ChatController extends GetxController {
  final TextEditingController sendMessage = TextEditingController();

  RxBool selectionMode = false.obs;
  Rx<Color?> cardColor = Colors.green.withOpacity(.2).obs;

  RxList<Message> messages = [
    Message(
        text: 'Hello There! i am Poulty Baba, let me know how i can help you',
        date: DateTime.now(),
        isSentByMe: false),
  ].obs;

  RxList<int> selectedMessages = <int>[].obs;

  toggleSelectionMode() {
    selectionMode.value = !selectionMode.value;
  }

  toggleSelection(index) {
    if (selectedMessages.contains(index)) {
      selectedMessages.remove(index);
    } else {
      selectedMessages.add(index);
    }
  }

  void clearSelection() {
    selectedMessages.clear();
    selectionMode.value = false;
    // ignore: invalid_use_of_protected_member
    for (var element in messages.value) {
      if (element.isSelected.value) {
        element.isSelected.value = false;
      }
    }
  }

  void deleteSelectedMessages() {
    for (var index in selectedMessages) {
      messages.removeAt(index);
    }
    clearSelection();
    saveMessages(messages);
  }

  void copyMessage(message, context) {
    // Copy text to clipboard
    Clipboard.setData(ClipboardData(text: message));

    // Show a confirmation SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Text copied to clipboard!')),
    );
    clearSelection();
  }

  // Gemini
  geminiChatList() async {
    final message = Message(
        text: sendMessage.text,
        date: DateTime.now(),
        isSentByMe: true);
    addMessage(message);
    final prompt = sendMessage.text;
    sendMessage.clear();

    final recentMessages =
        messages.sublist(messages.length > 10 ? messages.length - 10 : 0);

    // Build conversation context for the prompt
    final conversationHistory = recentMessages.map((msg) {
      return (msg.isSentByMe ? 'User: ' : 'Poultry Baba: ') + msg.text;
    }).join('\n');

    // Append the user's current prompt to the conversation history
    final fullPrompt = """
This is a conversation between User and Poultry Baba (Poultry Baba is you a Poultry Expert, i named you Poultry Baba).
Carry forward the context of the previous conversation and respond accordingly.
$conversationHistory
User: $prompt
Poultry Baba:""";

    try {
      final model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: 'AIzaSyDHoVrEn6YKi1AEU_WqhqQ1wT7SyOoYjOQ',
      );
      final content = [Content.text(fullPrompt)];
      final getResponse = await model.generateContent(content);
      final String response = getResponse.text.toString();

      final responseMessage = Message(
          text: response,
          date: DateTime.now(),
          isSentByMe: false);
      addMessage(responseMessage);
    } catch (e) {
      final errorMessage = Message(
          text: "Error generating response: $e",
          date: DateTime.now(),
          isSentByMe: false);
      addMessage(errorMessage);
    }
  }

  Future<void> saveMessages(List<Message> messageList) async {
    final prefs = await SharedPreferences.getInstance();

    // Convert the list of messages to a list of JSON strings
    final List<String> serializedMessages =
        messageList.map((message) => jsonEncode(message.toJson())).toList();

    // Save the list of JSON strings to SharedPreferences
    await prefs.setStringList('messages', serializedMessages);
  }

  loadMessages() async {
    final prefs = await SharedPreferences.getInstance();

    // Retrieve the list of JSON strings
    final List<String>? serializedMessages = prefs.getStringList('messages');

    if (serializedMessages == null) {
      return []; // Return an empty list if no messages are saved
    }

    // Convert the list of JSON strings back to a list of Message objects
    messages.value = serializedMessages
        .map((jsonString) => Message.fromJson(jsonDecode(jsonString)))
        .toList();
  }

  addMessage(message) {
    messages.add(message);
    saveMessages(messages);
  }
}