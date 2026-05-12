import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/foundation.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;

import '../database/models/task_model.dart';

class CalendarService {
  static final CalendarService _instance = CalendarService._internal();
  factory CalendarService() => _instance;
  CalendarService._internal();

  final DeviceCalendarPlugin _deviceCalendarPlugin = DeviceCalendarPlugin();
  String? _defaultCalendarId;
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;
    tzData.initializeTimeZones();
    _isInitialized = true;
  }

  Future<bool> _requestPermissions() async {
    var permissionsGranted = await _deviceCalendarPlugin.hasPermissions();
    if (permissionsGranted.isSuccess && !(permissionsGranted.data ?? false)) {
      permissionsGranted = await _deviceCalendarPlugin.requestPermissions();
      if (!permissionsGranted.isSuccess || !(permissionsGranted.data ?? false)) {
        return false;
      }
    }
    return true;
  }

  Future<void> _findDefaultCalendar() async {
    if (_defaultCalendarId != null) return;

    final calendarsResult = await _deviceCalendarPlugin.retrieveCalendars();
    if (calendarsResult.isSuccess && calendarsResult.data != null) {
      final calendars = calendarsResult.data!;
      // Try to find a writable calendar that looks like a Google account
      for (var calendar in calendars) {
        if (!(calendar.isReadOnly ?? true)) {
          if (calendar.accountName?.toLowerCase().contains('gmail') ?? false) {
            _defaultCalendarId = calendar.id;
            return;
          }
        }
      }
      
      // Fallback to the first writable calendar
      for (var calendar in calendars) {
        if (!(calendar.isReadOnly ?? true)) {
          _defaultCalendarId = calendar.id;
          return;
        }
      }
    }
  }

  /// Adds or updates a task in the calendar.
  /// Returns the calendarEventId.
  Future<String?> addOrUpdateTaskToCalendar(TaskModel task) async {
    try {
      await initialize();
      final hasPermissions = await _requestPermissions();
      if (!hasPermissions) {
        debugPrint("Calendar permissions not granted");
        return null;
      }

      await _findDefaultCalendar();
      if (_defaultCalendarId == null) {
        debugPrint("No writable calendar found");
        return null;
      }

      DateTime startDateTime = task.time;
      DateTime endDateTime = startDateTime.add(const Duration(hours: 1)); // Default 1 hour duration
      
      final event = Event(
        _defaultCalendarId,
        eventId: task.calendarEventId,
        title: task.title,
        description: task.description ?? '',
        start: tz.TZDateTime.from(startDateTime, tz.local),
        end: tz.TZDateTime.from(endDateTime, tz.local),
      );

      final result = await _deviceCalendarPlugin.createOrUpdateEvent(event);
      if (result?.isSuccess == true) {
        return result?.data; // Returns the event ID
      }
    } catch (e) {
      debugPrint("Error adding task to calendar: $e");
    }
    return null;
  }

  /// Deletes a task from the calendar
  Future<bool> deleteTaskFromCalendar(String? eventId) async {
    if (eventId == null) return false;
    
    try {
      final hasPermissions = await _requestPermissions();
      if (!hasPermissions) return false;
      
      await _findDefaultCalendar();
      if (_defaultCalendarId == null) return false;

      final result = await _deviceCalendarPlugin.deleteEvent(_defaultCalendarId, eventId);
      return result.isSuccess && result.data == true;
    } catch (e) {
      debugPrint("Error deleting task from calendar: $e");
      return false;
    }
  }
}
