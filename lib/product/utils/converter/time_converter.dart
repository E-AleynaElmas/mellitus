import 'package:cloud_firestore/cloud_firestore.dart';

class TimeStampConverter {
  static DateTime? dateTimeFromTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    } else if (timestamp is String) {
      return DateTime.tryParse(timestamp);
    }
    return null;
  }
}
