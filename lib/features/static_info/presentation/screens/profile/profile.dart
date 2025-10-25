import '../../../../authentications/presentation/screens/sign_in.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../controllers/profile/profile_controller.dart';
import '../../controllers/profile/rating_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/utils/utils.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'dart:io';

final RatingController ratingController = Get.put(RatingController());

final ProfileController profileController = Get.put(ProfileController());

class Setting extends StatelessWidget {
  const Setting({super.key});

  String? get userEmail => FirebaseAuth.instance.currentUser!.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            const SizedBox(height: 20),
            InkWell(
                borderRadius: BorderRadius.circular(77),
                onTap: () async {
                  await profileController.pickImage(shouldUpload: true);
                },
                child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Obx(() {
                      if (profileController.profileImageUrl.isNotEmpty) {
                        return FittedBox(
                          fit: BoxFit.fill,
                          child: CircleAvatar(
                              radius: 75,
                              backgroundColor: Colors.grey,
                              backgroundImage: CachedNetworkImageProvider(
                                  profileController.profileImageUrl.value)),
                        );
                      } else if (profileController
                          .profileImagePath.isNotEmpty) {
                        return FittedBox(
                            fit: BoxFit.fill,
                            child: CircleAvatar(
                                radius: 75,
                                backgroundColor: Colors.grey,
                                backgroundImage: Image.file(File(
                                        profileController.profileImagePath.value
                                            .toString()))
                                    .image));
                      } else {
                        return CircleAvatar(
                            radius: 75,
                            backgroundColor: Colors.grey,
                            child: Icon(
                                size: 100,
                                Icons.person,
                                color: Theme.of(context).brightness ==
                                        Brightness.light
                                    ? Colors.white
                                    : Colors.black54));
                      }
                    }))),
            Text(userEmail!, textAlign: TextAlign.center),
            const SizedBox(height: 5),
            Obx(() => Text(
              style: const TextStyle(fontSize: 16,),
              profileController.profileName.value,
              textAlign: TextAlign.center
            )),
            const SizedBox(height: 10),
            const Divider(),
            ListTile(
                onTap: () {},
                leading: Image.asset('images/remove_ad.png', width: 30),
                title: const Text('Remove Ads')),
            ListTile(
                onTap: () => showRating(context),
                leading: const Icon(Icons.rate_review_outlined, size: 30),
                title: const Text('Rate This App')),
            ListTile(
                onTap: () {
                  Share.share(
                      'https://play.google.com/store/apps/details?id=com.green_screen.pro');
                },
                leading: const Icon(Icons.share, size: 30),
                title: const Text('Share This App')),
            ListTile(
                onTap: () => aboutApp(context),
                leading: const Icon(Icons.adb_outlined, size: 30),
                title: const Text('About App')),
            ListTile(
                onTap: () => shareApp(
                    'https://datascienceunleashed.blogspot.com/2024/11/app-privacy-policy-generate-generic.html'),
                leading: const Icon(Icons.privacy_tip_outlined, size: 30),
                title: const Text('Privacy Policy')),
            ListTile(
                onTap: () => shareApp(
                    'https://datascienceunleashed.blogspot.com/2024/11/terms-conditions.html'),
                leading: const Icon(Icons.terminal, size: 30),
                title: const Text('Terms and Conditions')),
            ListTile(
                onTap: () => signOut(context),
                leading: const Icon(Icons.logout, size: 30),
                title: const Text('Log Out')),
          ],
        ),
      ),
    );
  }

  // About App
  aboutApp(context) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: h1('Poultry Pro – The Ultimate Poultry Farm & Flock Management App 🐔'),
              content: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        """Are you a poultry farmer, poultry business owner, or backyard chicken keeper looking for an efficient way to manage your flocks? Poultry Pro is the best poultry management app designed to help you track flock performance, feed consumption, vaccination schedules, expenses, and profitability—all in one place.

Whether you raise broiler chickens, layer hens, Golden Misri, Rhode Island Red, or other poultry breeds, this app provides expert tools to optimize your poultry farm business. From feed conversion ratio (FCR) calculation to team and task management, Poultry Pro simplifies every aspect of poultry farming, ensuring better efficiency and higher profits.\n"""
                      ),

                      h2('📌 Key Features of Poultry Pro:\n'),
                      h3('🐔 Poultry Breed Guide & Expert Tips\n'),

                      const Text(
                        """•  Get in-depth knowledge of various poultry breeds, including broilers, layers, Golden Misri, Aseel, Leghorn, and Desi chickens.
• Learn about breed-specific feeding schedules, growth rates, vaccination plans, and egg production.
• Follow best practices for disease prevention, poultry nutrition, and farm management.\n"""
                      ),

                      h3('📊 Feed Consumption & FCR Calculator\n'),

                      const Text("""•  Track daily feed consumption for different breeds.
•  Calculate the feed conversion ratio (FCR) to optimize feeding and reduce waste.
•  Adjust feeding schedules for better growth, weight gain, and egg production.\n"""),

                      h3('📅 Vaccination & Health Management\n'),

                      const Text("""•  Get a complete poultry vaccination schedule to prevent common diseases.
•  Set automatic reminders for upcoming vaccinations, medications, and deworming.
•  Improve flock health monitoring and reduce mortality rates.\n"""),

                      h3('👨‍👩‍👧‍👦 Flock & Team Management\n'),

                      const Text("""•  Add and manage multiple flocks with ease.
•  Assign team members with phone numbers and emails to improve coordination.
•  Delegate tasks like feeding, cleaning, vaccination, and sales to team members.
•  Get push notifications for task deadlines and send reminders via SMS or phone calls.\n"""),

                      h3('✅ Task & Progress Tracking\n'),

                      const Text("""•  Organize tasks into Ongoing and Completed categories for easy tracking.
•  Team members can mark tasks as done, notifying the flock owner.
•  Flock owners can mark the entire flock as completed once sold.\n"""),

                      h3('📈 Poultry Farm Expense & Profit Calculation\n'),

                      const Text("""•  Monitor poultry farm expenses in real-time.
•  Add budgets for each flock and track daily spending.
•  Record sales and calculate profit or loss effortlessly.
•  Optimize farm operations and maximize profitability.\n"""),
                      
                      h2('🔹 Why Poultry Pro?\n'),

                      const Text("""✅ All-in-One Poultry Farm Manager – From feed tracking to expense calculation, Poultry Pro covers every aspect of poultry business management.
✅ Saves Time & Reduces Costs – Automate feed, health, and expense tracking for improved efficiency.
✅ Boosts Productivity & Profitability – Keep track of flock health, expenses, and sales to make data-driven decisions.
✅ Perfect for All Poultry Farmers – Whether you own a commercial poultry farm, small-scale farm, or backyard poultry setup, this app is designed to simplify your work.\n"""),

                      h2('🐓 Who Can Use Poultry Pro?\n'),

                      const Text("""•  Commercial poultry farmers managing large-scale broiler and layer farming.
•  Small-scale poultry farm owners looking to track expenses and improve efficiency.
•  Backyard chicken keepers raising free-range chickens, organic poultry, or heritage breeds.
•  Poultry business owners selling eggs, meat, and poultry products.\n"""),

                      h2('📢 Improve Your Poultry Business Today!\n'),

                      const Text("""With Poultry Pro, you can streamline flock management, optimize feed consumption, reduce losses, and maximize farm profits. Whether you’re a professional poultry farmer or just starting in the poultry farming business, this app will help you stay organized and make informed decisions."""),

                    ]),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('OK', style: TextStyle(fontSize: 16)))
              ],
            ));
  }

  // Sign Out
  signOut(context) {
    FirebaseAuth.instance.signOut().then((value) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (constext) => const SignIn()));
    }).onError((error, stackTrace) {
      Utils().toastMessage(error);
    });
  }

  // Build Rating Bar
  Widget buildRating() {
    return RatingBar.builder(
        initialRating: ratingController.rating.value,
        itemBuilder: (context, _) => const Icon(
              Icons.star,
              color: Colors.amber,
            ),
        updateOnDrag: true,
        onRatingUpdate: (rating) {
          ratingController.updateRating(rating);
        });
  }

  // Rating Dialog
  showRating(context) => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            title: const Text('Rate This App', textAlign: TextAlign.center),
            content: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Do you like this App? Please leave the Rating.',
                      textAlign: TextAlign.center),
                  const SizedBox(
                    height: 32,
                  ),
                  buildRating()
                ]),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel', style: TextStyle(fontSize: 16))),
              TextButton(
                  onPressed: () {
                    if (ratingController.rating.value == 5.0) {
                      Navigator.pop(context);
                      shareApp(
                          'https://play.google.com/store/apps/details?id=com.green_screen.pro');
                    } else {
                      Navigator.pop(context);
                      Utils().toastMessage('Thank you for your FeedBack.',
                          color: Colors.green);
                    }
                  },
                  child: const Text('Rate', style: TextStyle(fontSize: 18)))
            ],
          ));

  // Share App
  shareApp(link) async {
    final url = Uri.parse(link);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
  h1(String text){
    return Text(text,style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold));
  }
  h2(text){
    return Text(text,style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold));
  }
  h3(text){
    return Text(text,style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold));
  }
}
