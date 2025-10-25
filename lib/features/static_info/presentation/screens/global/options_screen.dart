import '../../controllers/theme/theme_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../widgets/image_box.dart';
import '../../widgets/header.dart';
import 'package:get/get.dart';

ThemeController themeController = Get.put(ThemeController());

class OptionsScreen extends StatelessWidget {
  final String title,
      name1,
      name2,
      name3,
      name4,
      image1,
      image2,
      image3,
      image4;
  final Function() ontap1, ontap2, ontap3, ontap4;

  const OptionsScreen(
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
      required this.ontap4});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          actions: [
            title == 'Home'
                ? IconButton(
                    onPressed: () {
                      Theme.of(context).brightness == Brightness.light
                          ? themeController.switchTheme('dark')
                          : themeController.switchTheme('light');
                    },
                    icon: Icon(Theme.of(context).brightness == Brightness.light
                        ? Icons.dark_mode
                        : Icons.light_mode))
                : const SizedBox()
          ],
        ),
        body: ListView(
          children: [
            Header(size: MediaQuery.of(context).size.height * .20),
            const SizedBox(height: 20),
            const Center(child: Text('Choose your option')),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageBox(name: name1, img: image1, onPressed: ontap1),
                const SizedBox(width: 20),
                ImageBox(name: name2, img: image2, onPressed: ontap2)
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageBox(name: name3, img: image3, onPressed: ontap3),
                const SizedBox(width: 20),
                ImageBox(name: name4, img: image4, onPressed: ontap4)
              ],
            )
          ],
        ),
      ),
    );
  }
}

FirebaseAuth auth = FirebaseAuth.instance;
