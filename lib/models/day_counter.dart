import 'package:uuid/uuid.dart';

class DayCounter {
  final String id;
  String title;
  DateTime createdAt;

  DayCounter({String? id, required this.title, required this.createdAt})
    : id = id ?? const Uuid().v4();

  int get daysCount {
    final now = DateTime.now();
    // Normalize dates to ignore time for day calculation
    final date1 = DateTime(createdAt.year, createdAt.month, createdAt.day);
    final date2 = DateTime(now.year, now.month, now.day);
    return date2.difference(date1).inDays;
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'createdAt': createdAt.toIso8601String()};
  }

  factory DayCounter.fromJson(Map<String, dynamic> json) {
    return DayCounter(
      id: json['id'],
      title: json['title'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
