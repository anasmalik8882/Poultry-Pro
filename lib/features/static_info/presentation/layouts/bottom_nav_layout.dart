import 'package:pms/features/chat_bot/presentation/controllers/chat_controller.dart';
import '../controllers/layouts/bottom_nav_layout_controller.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavLayout extends StatelessWidget {
  const BottomNavLayout({super.key});

  @override
  Widget build(BuildContext context) {
    BottomNavLayoutController controller = Get.put(BottomNavLayoutController());
    ChatController chatController = Get.put(ChatController());

    return WillPopScope(
      onWillPop: () async {
        if (chatController.selectionMode.value) {
          chatController.clearSelection();
          return false;
        }
        bool shouldExit = await showExitConfirmationDialog(context);
        return shouldExit;
      },
      child: SafeArea(
          child: Scaffold(
        body: Obx(() => controller.screens[controller.index.value]),
        bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(.5),
              spreadRadius: 2,
              blurRadius: 8,
              blurStyle: BlurStyle.inner,
              offset: const Offset(0, -1)
            )
          ]
        ),
          child: Card(
            margin: const EdgeInsets.all(0),
            elevation: 5,
            shape: const RoundedRectangleBorder(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                child: GNav(
                    iconSize: 22,
                    selectedIndex: controller.index.value,
                    //backgroundColor: Colors.white,
                    hoverColor: Colors.grey,
                    gap: 8,
                    //activeColor: Theme.of(context).primaryColor,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    duration: const Duration(milliseconds: 400),
                    tabBackgroundColor: Colors.black.withOpacity(0.4),
                    //color: Theme.of(context).primaryColor,
                    tabs: [
                      const GButton(
                        icon: Icons.chat,
                        text: 'Poultry Baba',
                      ),
                      checkrole.isEmployee.value
                          ? const GButton(
                              icon: Icons.task,
                              text: 'Tasks',
                            )
                          : const GButton(
                              icon: Icons.manage_accounts,
                              text: 'Manager',
                            ),
                      const GButton(
                        icon: Icons.home,
                        text: 'Home',
                      ),
                      const GButton(
                        icon: Icons.attach_money,
                        text: 'Expenses',
                      ),
                      const GButton(
                        icon: Icons.person,
                        text: 'Profile',
                      )
                    ],
                    onTabChange: (value) {
                      controller.index.value = value;
                    }
                  ),
              )
            )
          )
        )
      ))
    );
  }

  Future<bool> showExitConfirmationDialog(BuildContext context) async {
    return await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Exit App'),
              content: const Text('Are you sure you want to exit?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false), // Cancel
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true), // Exit
                  child: const Text('Exit'),
                ),
              ],
            );
          },
        ) ??
        false; // Default to false if dialog is dismissed
  }
}
