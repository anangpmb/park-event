import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateUtil {
  String getCurrentDate(String formatted) {
    DateTime now = DateTime.now();
    return DateFormat(formatted).format(now);
  }

  String setFormatDate(DateTime time, String formatted) {
    return DateFormat(formatted).format(time);
  }

  DateTime convertToDateTime(TimeOfDay tod, {DateTime? date}) {
    final now = date ?? DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      tod.hour,
      tod.minute,
    );
  }
}
