//
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'firebase/firebase_service.dart';
// class CustomLocalNotifications {
// /*
//   static final notification = FlutterLocalNotificationsPlugin();
// */
//   static Future getNotificationDetails() async {
//     var androidPlatformChannelSpecifics = const AndroidNotificationDetails(
//       'turtle_channel',
//       'Turtle High Importance Notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//       ticker: 'ticker',
//       enableVibration: true,
//       playSound: false,
//     );
//     var iosPlatformChannelSpecifics = const DarwinNotificationDetails();
//     return NotificationDetails(
//       android: androidPlatformChannelSpecifics,
//       iOS: iosPlatformChannelSpecifics,
//     );
//   }
//
//   static Future<void> showNotificationsLocal(
//       {int id = 0, String? title, String? body, String? payload}) async {
//     await FirebaseService.flutterLocalNotificationsPlugin.show(
//       id,
//       title,
//       body,
//       await getNotificationDetails(),
//       //payload: payload,
//     );
//   }
// }
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

class CustomAwesomeNotifications {
  static Future<void> showNotificationsLocal({
    required int id,
    required String title,
    required String body,
    String? payload,
    String channelKey = 'turtle_channel',
    NotificationCategory category = NotificationCategory.Message,
    bool wakeUpScreen = true,
    bool criticalAlert = false,
    List<NotificationActionButton>? actionButtons,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: channelKey,
        title: title,
        body: body,
        payload: payload != null ? {'data': payload} : null,
        wakeUpScreen: wakeUpScreen,
        criticalAlert: criticalAlert,
        category: category,
        notificationLayout: NotificationLayout.Default,
        showWhen: true,
        autoDismissible: true,
        displayOnForeground: true,
        displayOnBackground: true,
        icon: null, // استخدم الأيقونة الافتراضية
      ),
      actionButtons: actionButtons,
    );
  }

  // دالة مخصصة للرحلات
  static Future<void> showTripNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
    bool showActions = false,
  }) async {
    List<NotificationActionButton>? actions;

    if (showActions) {
      actions = [
        NotificationActionButton(
          key: 'view_trip',
          label: 'عرض الرحلة',
          actionType: ActionType.SilentAction,
          color: Colors.blue,
        ),
        NotificationActionButton(
          key: 'dismiss',
          label: 'إغلاق',
          actionType: ActionType.SilentAction,
          color: Colors.grey,
        ),
      ];
    }

    await showNotificationsLocal(
      id: id,
      title: title,
      body: body,
      payload: payload,
      category: NotificationCategory.Transport,
      actionButtons: actions,
    );
  }

  // دالة لإظهار إشعار فوري
  static Future<void> showInstantNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    await showNotificationsLocal(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title: title,
      body: body,
      payload: payload,
    );
  }

  // دالة لإلغاء إشعار محدد
  static Future<void> cancelNotification(int id) async {
    await AwesomeNotifications().cancel(id);
  }

  // دالة لإلغاء جميع الإشعارات
  static Future<void> cancelAllNotifications() async {
    await AwesomeNotifications().cancelAll();
  }

  // دالة للتحقق من الأذونات
  static Future<bool> isNotificationAllowed() async {
    return await AwesomeNotifications().isNotificationAllowed();
  }

  // دالة لطلب الأذونات
  static Future<void> requestPermissions() async {
    await AwesomeNotifications().requestPermissionToSendNotifications();
  }
}
