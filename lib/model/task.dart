import 'package:yapilacaklar_uygulamasi/constants/tasktype.dart';

class Task {
  Task({
    required this.type,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.date,
    required this.time,
  });

  final TaskType type;
  final String title;
  final String description;
  bool isCompleted;
  final String date;
  final String time;
}