import 'features/static_info/presentation/controllers/theme/theme_controller.dart';
import 'features/authentications/presentation/controllers/sign_up_controller.dart';
import 'features/flock_management/data/data_sources/notification_api.dart';
import 'features/static_info/presentation/layouts/bottom_nav_layout.dart';
import 'features/chat_bot/presentation/controllers/chat_controller.dart';
import 'features/authentications/presentation/screens/sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:workmanager/workmanager.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) {
    NotificationApi.showNotification(
        title: inputData!['title'],
        body: inputData['body'],
        id: inputData['id']);

    return Future.value(true);
  });
}

Future<void> main() async {
final SignUpController signUpController = Get.put(SignUpController());
final ChatController chatController = Get.put(ChatController());
  WidgetsFlutterBinding.ensureInitialized();
  chatController.loadMessages();
  await NotificationApi.init();
  Workmanager().initialize(
      callbackDispatcher, 
      isInDebugMode: true);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF767785),
    ),
  );
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyDdrr49SshMutk8T3vlmxepg7PP0BtwZKA',
      appId: '1:196933102083:android:9dfd6534c0900565113c36',
      messagingSenderId: '196933102083',
      projectId: 'poultry-pro-pms',
      storageBucket: 'poultry-pro-pms.firebasestorage.app'));
  themeController.getCurrentTheme();
  signUpController.getUserRole();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => MaterialApp(
        title: 'Poultry Pro',

        // Theme for Light Mode
        theme: ThemeData(

            useMaterial3: true,
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
                //.copyWith(background: Colors.grey[300]),

            // AppBar Theme
            appBarTheme: AppBarTheme(
                centerTitle: true,
                elevation: 1,
                color: Colors.grey[100],
                shadowColor: Colors.black)),

        // Theme for Dark Mode
        darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
            colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue, brightness: Brightness.dark),
            brightness: Brightness.dark,
            appBarTheme: const AppBarTheme(
                centerTitle: true,
                elevation: 1,
                shadowColor: Colors.white),
            textButtonTheme: TextButtonThemeData(
                style: ButtonStyle(
                    foregroundColor: MaterialStateProperty.resolveWith(
                        (state) => Colors.blue))),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith(
                      (state) => Colors.white)),
            )),
        themeMode: themeController.themeMode,
        home: user != null ? const BottomNavLayout() : const SignIn()));
  }
}

final ThemeController themeController = Get.put(ThemeController());
final user = FirebaseAuth.instance.currentUser;
