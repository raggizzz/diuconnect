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

Future<void> scheduleCycleNotifications({
  required DateTime? nextPeriodDate,
  required DateTime? fertilePeriodStart,
  required DateTime? ovulationDate,
  DateTime? removalDate,
}) async {
  // Guard: no-op on web or non-mobile platforms
  if (kIsWeb ||
      (defaultTargetPlatform != TargetPlatform.android &&
          defaultTargetPlatform != TargetPlatform.iOS)) {
    return;
  }

  // Initialize plugin
  final plugin = FlutterLocalNotificationsPlugin();
  const initializationSettings = InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    iOS: DarwinInitializationSettings(),
  );
  await plugin.initialize(initializationSettings);

  // Initialize timezone
  tzdata.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('America/Sao_Paulo'));

  // Cancel previous cycle notifications
  await plugin.cancel(101);
  await plugin.cancel(102);
  await plugin.cancel(103);
  await plugin.cancel(201);
  await plugin.cancel(202);
  await plugin.cancel(301);

  // Shared channel details
  const androidDetails = AndroidNotificationDetails(
    'diu_ciclo',
    'Ciclo Menstrual',
    channelDescription: 'Notificações inteligentes sobre o ciclo menstrual',
    importance: Importance.high,
    priority: Priority.high,
  );
  const notificationDetails = NotificationDetails(
    android: androidDetails,
    iOS: DarwinNotificationDetails(),
  );

  final now = tz.TZDateTime.now(tz.local);

  // Helper: build a TZDateTime for a given date at a given hour/minute
  tz.TZDateTime atTime(DateTime date, int hour, int minute) {
    return tz.TZDateTime(
      tz.local,
      date.year,
      date.month,
      date.day,
      hour,
      minute,
    );
  }

  // ID 101 — 1 day before nextPeriodDate at 09:00
  if (nextPeriodDate != null) {
    final target =
        atTime(nextPeriodDate.subtract(const Duration(days: 1)), 9, 0);
    if (target.isAfter(now)) {
      await plugin.zonedSchedule(
        101,
        'Sua menstruação está chegando 🌸',
        'A previsão é para amanhã. Que tal já deixar absorventes à mão?',
        target,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: null,
      );
    }
  }

  // ID 102 — on nextPeriodDate at 08:00
  if (nextPeriodDate != null) {
    final target = atTime(nextPeriodDate, 8, 0);
    if (target.isAfter(now)) {
      await plugin.zonedSchedule(
        102,
        'Dia previsto da menstruação',
        'O app calculou que hoje pode ser o primeiro dia do seu ciclo.',
        target,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: null,
      );
    }
  }

  // ID 103 — 3 days after nextPeriodDate at 09:00
  if (nextPeriodDate != null) {
    final target =
        atTime(nextPeriodDate.add(const Duration(days: 3)), 9, 0);
    if (target.isAfter(now)) {
      await plugin.zonedSchedule(
        103,
        'Chegou? Registre no app 📅',
        'Se sua menstruação veio, registre para deixar as previsões mais precisas.',
        target,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: null,
      );
    }
  }

  // ID 201 — on fertilePeriodStart at 09:00
  if (fertilePeriodStart != null) {
    final target = atTime(fertilePeriodStart, 9, 0);
    if (target.isAfter(now)) {
      await plugin.zonedSchedule(
        201,
        'Período fértil começou 🌿',
        'Você está na sua janela fértil. Atenção redobrada se quiser evitar gravidez.',
        target,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: null,
      );
    }
  }

  // ID 202 — on ovulationDate at 09:00
  if (ovulationDate != null) {
    final target = atTime(ovulationDate, 9, 0);
    if (target.isAfter(now)) {
      await plugin.zonedSchedule(
        202,
        'Dia provável de ovulação',
        'Hoje é o pico do seu período fértil. Registre sintomas se notar algo diferente.',
        target,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: null,
      );
    }
  }

  // ID 301 — 30 days before removalDate at 09:00 (optional)
  if (removalDate != null) {
    final target =
        atTime(removalDate.subtract(const Duration(days: 30)), 9, 0);
    if (target.isAfter(now)) {
      await plugin.zonedSchedule(
        301,
        'Seu DIU precisa ser revisado em breve 🏥',
        'Em 30 dias é a data prevista para a remoção. Que tal agendar uma consulta?',
        target,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: null,
      );
    }
  }
}
