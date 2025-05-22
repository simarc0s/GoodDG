import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:html' as html;

class NotificationService {
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;
  NotificationService._();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    try {
      tz.initializeTimeZones();

      if (!kIsWeb) {
        const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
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
      print('Serviço de notificações inicializado com sucesso!');
    } catch (e) {
      print('Erro ao inicializar notificações: $e');
    }
  }

  Future<void> _requestPermission() async {
    try {
      if (kIsWeb) {
        // Solicita permissão usando a API nativa do navegador
        final permission = await html.Notification.requestPermission();
        print('Permissão de notificação do navegador: $permission');
      }
    } catch (e) {
      print('Erro ao solicitar permissão: $e');
    }
  }

  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      print('Tentando mostrar notificação: $title');
      
      if (kIsWeb) {
        // No navegador, usa a API nativa de notificações
        if (html.Notification.permission == 'granted') {
          html.Notification(title, body: body);
          print('Notificação web enviada com sucesso!');
        } else {
          await _requestPermission();
          if (html.Notification.permission == 'granted') {
            html.Notification(title, body: body);
            print('Notificação web enviada com sucesso após permissão!');
          }
        }
      } else {
        // Em dispositivos móveis/desktop, usa o plugin flutter_local_notifications
        final details = NotificationDetails(
          android: const AndroidNotificationDetails(
            'instant_notifications',
            'Instant Notifications',
            channelDescription: 'Notificações instantâneas para teste',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        );

        await _notifications.show(id, title, body, details);
        print('Notificação móvel/desktop enviada com sucesso!');
      }
    } catch (e) {
      print('Erro ao mostrar notificação: $e');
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
      if (kIsWeb) {
        // No navegador, mostra uma notificação instantânea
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
              channelDescription: 'Notificações diárias do GoodDG',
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
        print('Notificação agendada para ${hour}:${minute}');
      }
    } catch (e) {
      print('Erro ao agendar notificação: $e');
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
        print('Notificação $id cancelada');
      }
    } catch (e) {
      print('Erro ao cancelar notificação: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    try {
      if (!kIsWeb) {
        await _notifications.cancelAll();
        print('Todas as notificações canceladas');
      }
    } catch (e) {
      print('Erro ao cancelar todas as notificações: $e');
    }
  }
} 