import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String get formatForApi => DateFormat('yyyy-MM-dd', 'en').format(this);

  String get formatForNotification =>
      DateFormat('yyyy-MM-dd hh:mm a', 'en').format(this);

  String get getTime => DateFormat('hh:mm a', 'en').format(this);

  String get years => DateFormat('yyyy', 'en').format(this);
}

extension TimeExtension on TimeOfDay {
  String get formatForApi {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m:00';
  }
}
