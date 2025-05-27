import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:html' as html;

class NotificationService {
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;
  NotificationService._();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  DateTime? _lastNotificationTime;
  static const Duration _notificationCooldown = Duration(seconds: 5);

  Future<void> initialize() async {
    if (_initialized) return;

    try {
      tz.initializeTimeZones();

      if (!kIsWeb) {
        const androidSettings =
            AndroidInitializationSettings('@mipmap/ic_launcher');
        const iosSettings = DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

        final settings = InitializationSettings(
          android: androidSettings,
          iOS: iosSettings,
        );

        await _notifications.initialize(settings);
      }

      _initialized = true;
      print('Notification service initialized successfully!');
    } catch (e) {
      print('Error initializing notifications: $e');
    }
  }

  Future<void> _requestPermission() async {
    try {
      if (kIsWeb) {
        final permission = await html.Notification.requestPermission();
        print('Browser notification permission: $permission');
      }
    } catch (e) {
      print('Error requesting permission: $e');
    }
  }

  bool _canShowNotification() {
    if (_lastNotificationTime == null) return true;
    
    final now = DateTime.now();
    final timeSinceLastNotification = now.difference(_lastNotificationTime!);
    return timeSinceLastNotification >= _notificationCooldown;
  }

  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      if (!_canShowNotification()) {
        print('Notification blocked by cooldown');
        return;
      }

      print('Attempting to show notification: $title');
      _lastNotificationTime = DateTime.now();

      if (kIsWeb) {
        if (html.Notification.permission == 'granted') {
          html.Notification(title, body: body);
          print('Web notification sent successfully!');
        } else {
          await _requestPermission();
          if (html.Notification.permission == 'granted') {
            html.Notification(title, body: body);
            print('Web notification sent successfully after permission!');
          }
        }
      } else {
        final details = NotificationDetails(
          android: const AndroidNotificationDetails(
            'instant_notifications',
            'Instant Notifications',
            channelDescription: 'Instant notifications for testing',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        );

        await _notifications.show(id, title, body, details);
        print('Mobile/desktop notification sent successfully!');
      }
    } catch (e) {
      print('Error showing notification: $e');
    }
  }

  Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    try {
      if (!_canShowNotification()) {
        print('Scheduled notification blocked by cooldown');
        return;
      }

      _lastNotificationTime = DateTime.now();

      if (kIsWeb) {
        await showInstantNotification(id: id, title: title, body: body);
      } else {
        await _notifications.zonedSchedule(
          id,
          title,
          body,
          _nextInstanceOfTime(hour, minute),
          NotificationDetails(
            android: AndroidNotificationDetails(
              'daily_notifications',
              'Daily Notifications',
              channelDescription: 'Daily notifications from GoodDG',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.time,
        );
        print('Notification scheduled for $hour:$minute');
      }
    } catch (e) {
      print('Error scheduling notification: $e');
    }
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    return scheduledDate;
  }

  Future<void> cancelNotification(int id) async {
    try {
      if (!kIsWeb) {
        await _notifications.cancel(id);
        print('Notification $id cancelled');
      }
    } catch (e) {
      print('Error cancelling notification: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    try {
      if (!kIsWeb) {
        await _notifications.cancelAll();
        print('All notifications cancelled');
      }
    } catch (e) {
      print('Error cancelling all notifications: $e');
    }
  }
}
