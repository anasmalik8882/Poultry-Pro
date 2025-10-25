import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../auth_screens/sign_in.dart';
import '../management/todo_screen.dart';
import '../helper/helper.dart';
import '../utils/utils.dart';

class GlobalScreen extends StatelessWidget {
  final String title;
  final String name1;
  final String name2;
  final String name3;
  final String name4;
  final String image1;
  final String image2;
  final String image3;
  final String image4;
  final Function ontap1;
  final Function ontap2;
  final Function ontap3;
  final Function ontap4;
  final bool centertitle;
  final bool isSignoutButton;
  final bool isManagementButton;
  const GlobalScreen(
      {super.key,
      required this.title,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.name4,
      required this.image1,
      required this.image2,
      required this.image3,
      required this.image4,
      required this.ontap1,
      required this.ontap2,
      required this.ontap3,
      required this.ontap4,
      this.centertitle = true,
      this.isSignoutButton = false,
      this.isManagementButton = false});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          centerTitle: centertitle,
          actions: [
            isSignoutButton ? IconButton(
                onPressed: () {
                  auth.signOut().then((value) {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (constext) => const SignIn()));
                  }).onError((error, stackTrace) {
                    Utils().toastMessage(error);
                  });
                },
                icon: const Icon(Icons.logout_sharp)) : const SizedBox(),
            isManagementButton ? IconButton(
                onPressed: () {
                  Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (constext) => const TodoScreen()));
                },
                icon: const Icon(Icons.assignment)) : const SizedBox(),
          ],
        ),
        body: SafeArea(
          child: ListView(
            children: [
              header(MediaQuery.of(context).size.height * .20),
              const SizedBox(height: 20),
              const Center(child: Text('Choose your option')),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  imageBox(name1, image1, ontap1),
                  const SizedBox(width: 20),
                  imageBox(name2, image2, ontap2)
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  imageBox(name3, image3, ontap3),
                  const SizedBox(width: 20),
                  imageBox(name4, image4, ontap4)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

FirebaseAuth auth = FirebaseAuth.instance;
