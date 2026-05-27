// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

bool _supportsLocalNotifications() {
  if (kIsWeb) {
    return false;
  }

  return defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;
}

Future<FlutterLocalNotificationsPlugin> _createNotificationPlugin() async {
  final plugin = FlutterLocalNotificationsPlugin();
  const initializationSettings = InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    iOS: DarwinInitializationSettings(),
  );
  await plugin.initialize(initializationSettings);
  return plugin;
}

Future scheduleNotification(
  String? title,
  String? content,
  DateTime?
      dateTime, // Change type to DateTime for combined date and time parameter
) async {
  if (!_supportsLocalNotifications() ||
      title == null ||
      content == null ||
      dateTime == null) {
    return;
  }

  await requestNotificationPermissions();

  tzdata.initializeTimeZones();
  final flutterLocalNotificationsPlugin = await _createNotificationPlugin();
  final notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      channelDescription: 'Lembretes personalizados do aplicativo DIU ConecTa',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    ),
    iOS: const DarwinNotificationDetails(),
  );
  final scheduledTime = tz.TZDateTime.from(
    dateTime,
    tz.local,
  );

  await flutterLocalNotificationsPlugin.zonedSchedule(
    0,
    title,
    content,
    scheduledTime,
    notificationDetails,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    matchDateTimeComponents: DateTimeComponents.time,
    payload: 'Custom_Sound',
  );
}
