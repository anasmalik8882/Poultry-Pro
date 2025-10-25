import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';

class NotificationApi {
  static final _notifications = FlutterLocalNotificationsPlugin();

  static onDidReceiveNotification(notification) async {}

  static notificationDetails() {
    return const NotificationDetails(
        android: AndroidNotificationDetails('channelId', 'channelName',
            importance: Importance.max),
        iOS: DarwinNotificationDetails());
  }

  static Future init({bool initScheduled = false}) async {
    const DarwinInitializationSettings ios = DarwinInitializationSettings();
    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: android, iOS: ios);
    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    await _notifications.initialize(settings,
        onDidReceiveNotificationResponse: onDidReceiveNotification,
        onDidReceiveBackgroundNotificationResponse: onDidReceiveNotification);
  }

  static Future showNotification({
    int id = 0,
    String? title,
    String? body,
    String? payload,
  }) {
    return _notifications.show(id, title, body, notificationDetails());
  }

  // static Future showScheduledNotification(
  //     {int id = 0,
  //     String? title,
  //     String? body,
  //     String? payload,
  //     required DateTime scheduledTime}) {
  //   final sdkInt = Platform.operatingSystemVersion.split(' ')[1];
  //   if (sdkInt >= 26) {
  //     return _notifications.zonedSchedule(id, title, body,
  //         tz.TZDateTime.from(scheduledTime, tz.local), notificationDetails(),
  //         androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  //         uiLocalNotificationDateInterpretation:
  //             UILocalNotificationDateInterpretation.absoluteTime,
  //         matchDateTimeComponents: DateTimeComponents.dateAndTime);
  //   } else {
  //     return Workmanager().registerOneOffTask(
  //       "task-identifier",
  //       "simpleTask",
  //       initialDelay: const Duration(seconds: 7),
  //       constraints: Constraints(networkType:NetworkType.not_required)
  //     );
  //   }
  // }


  static Future showScheduledNotification(
      {int id = 0,
      String? title,
      String? body,
      String? payload,
      required DateTime scheduledTime}) {
        
    final remainingSeconds = scheduledTime.difference(DateTime.now()).inSeconds;
    final delay = remainingSeconds > 0 ? remainingSeconds : 3;

    return Workmanager().registerOneOffTask(
        "$id", "You have exceed the task deadline.",
        initialDelay: Duration(seconds: delay),
        constraints: Constraints(networkType: NetworkType.notRequired),
        inputData: {'title': title, 'body': body, 'id': id});
  }
}
