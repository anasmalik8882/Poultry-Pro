import 'package:cached_network_image/cached_network_image.dart';
import 'package:grouped_list/grouped_list.dart';
import '../controllers/chat_controller.dart';
import 'package:flutter/material.dart';
import '../../data/model/message.dart';
import 'package:get/get.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = Get.put(ChatController());
    final themeColor = Theme.of(context).primaryColor;
    final brightness = Theme.of(context).brightness;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Obx(() {
            final selectedCount = chatController.selectedMessages.length;

            return chatController.selectionMode.value
                ? Text('$selectedCount Selected')
                : const Row(
                    children: [
                      FittedBox(
                        fit: BoxFit.fill,
                        child: CircleAvatar(
                            backgroundColor: Colors.grey,
                            backgroundImage: CachedNetworkImageProvider(
                                'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjLUpussipvPxsVU0Cahl9nFaXMKx8D8vKT3WPx5RoMmTDQB4NeiytKS43SFu9O0018pHXHH3mpu-mDs1tGvQMDFV43MRxJuJ1AE8bmd9caBUSDvcVOKO9HDeItl_XFLlfNlaH1ERURZ4lb3ksfSpSFIuEzbmAEhp1ub30Jl2xDyhsKvEV4WwDILC4hSr3A/s320/WhatsApp%20Image%202025-01-22%20at%206.45.43%20PM.jpeg')),
                      ),
                      SizedBox(width: 10),
                      Text('Poultry Baba', style: TextStyle(fontSize: 18)),
                    ],
                  );
          }),
          actions: [
            Obx(() {
              final selectedCount = chatController.selectedMessages.length;
              return selectedCount == 0
                  ? const SizedBox()
                  : Row(
                      children: [
                        if (selectedCount == 1)
                          IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () {
                              chatController.copyMessage(
                                  // ignore: invalid_use_of_protected_member
                                  chatController.messages.value[chatController.selectedMessages.value[0]].text,
                                  context
                              );
                            },
                          ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            chatController.deleteSelectedMessages();
                          },
                        ),
                      ],
                    );
            }),
          ],
        ),
        body: Column(
          children: [
            Expanded(child: Obx(() {
              // ignore: invalid_use_of_protected_member
              final messages = chatController.messages.value;
              return GroupedListView<Message, DateTime>(
                  padding: const EdgeInsets.all(8),
                  reverse: true,
                  order: GroupedListOrder.DESC,
                  useStickyGroupSeparators: true,
                  floatingHeader: true,
                  elements: messages,
                  groupBy: (message) => DateTime(
                      message.date.year, message.date.month, message.date.day),
                  groupHeaderBuilder: (message) => SizedBox(
                        height: 40,
                        child: Center(
                          child: Card(
                            elevation: 3,
                            shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(7))),
                            color: themeColor,
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                '${months[message.date.month - 1]} ${message.date.day}, ${message.date.year}',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                  itemBuilder: (
                    context,
                    Message message,
                  ) {
                    return InkWell(onLongPress: () {
                      chatController.toggleSelectionMode();
                      if (chatController.selectionMode.value == false) {
                        chatController.clearSelection();
                      }
                    }, onTap: () {
                      if (chatController.selectionMode.value) {
                        message.isSelected.value = !message.isSelected.value;

                          chatController.toggleSelection(messages.indexOf(message));
                      }
                      
                      print(messages.indexOf(message).toString());
                    }, child: Obx(
                      () {
                        return Container(
                          width: double.infinity,
                          color: message.isSelected.value
                              ? chatController.cardColor.value
                              : null,
                          child: Align(
                              alignment: message.isSentByMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Obx(
                                () {
                                  return Container(
                                      constraints: BoxConstraints(
                                          maxWidth: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.7),
                                      child: Card(
                                          elevation: 3,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                              topLeft: message.isSentByMe
                                                  ? const Radius.circular(12)
                                                  : Radius.zero,
                                              topRight:
                                                  const Radius.circular(12),
                                              bottomLeft:
                                                  const Radius.circular(12),
                                              bottomRight: message.isSentByMe
                                                  ? Radius.zero
                                                  : const Radius.circular(12),
                                            ),
                                          ),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: message.isSelected.value
                                                  ? chatController
                                                      .cardColor.value
                                                  : null,
                                              borderRadius: BorderRadius.only(
                                                topLeft: message.isSentByMe
                                                    ? const Radius.circular(12)
                                                    : Radius.zero,
                                                topRight:
                                                    const Radius.circular(12),
                                                bottomLeft:
                                                    const Radius.circular(12),
                                                bottomRight: message.isSentByMe
                                                    ? Radius.zero
                                                    : const Radius.circular(12),
                                              ),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(12),
                                              child: Text(message.text),
                                            ),
                                          )));
                                },
                              )),
                        );
                      },
                    ));
                  });
            })),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              color: brightness == Brightness.light ? Colors.white : null,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.emoji_emotions_outlined,
                        color: Colors.grey),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: chatController.sendMessage,
                      maxLines: 5,
                      minLines: 1,
                      keyboardType: TextInputType.multiline,
                      decoration: const InputDecoration(
                        hintText: 'Type a message...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send,
                        color: brightness == Brightness.light
                            ? Theme.of(context).primaryColor
                            : Colors.grey),
                    onPressed: () async {
                      chatController.geminiChatList();
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> get months => [
        'January',
        'Feburary',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ];
}
