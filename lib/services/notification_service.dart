import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Wraps local, on-device notifications used for program reminders.
///
/// There is no backend yet, so reminders are scheduled entirely on-device:
/// picking a program and a lead time (e.g. "1 day before") books a local
/// notification via [scheduleReminder]. Nothing here talks to a server.
class NotificationService {
  NotificationService._internal();
  static final NotificationService instance = NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    tz_data.initializeTimeZones();
    try {
      tz.setLocalLocation(tz.getLocation('Asia/Kathmandu'));
    } catch (_) {
      // Falls back to UTC if the timezone database lookup fails for any
      // reason; scheduling still works, just not Nepal-local by default.
    }

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _plugin.initialize(initSettings);

    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    _initialized = true;
  }

  /// Schedules a reminder for [scheduledDate]. [id] should be stable and
  /// derived from the program id so re-scheduling / cancelling is reliable.
  Future<void> scheduleReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    await init();
    if (scheduledDate.isBefore(DateTime.now())) return;

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'program_reminders',
          'Program Reminders',
          channelDescription:
              'Reminders for Osho Tapoban programs you are watching',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> cancelReminder(int id) async {
    await init();
    await _plugin.cancel(id);
  }

  /// Stable notification id derived from a program id string.
  static int idFor(String programId) => programId.hashCode & 0x7fffffff;
}
