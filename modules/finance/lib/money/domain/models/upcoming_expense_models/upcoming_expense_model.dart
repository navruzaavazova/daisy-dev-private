import 'package:finance/finance.dart';

class UpcomingExpenseModel {
  final String title;
  final String description;
  final double amount;
  final DateTime dueDate;
  final String category;
  final bool isRepetitive;
  final UpcomingExpenseStatus status;

  UpcomingExpenseModel({
    required this.title,
    required this.description,
    required this.amount,
    required this.dueDate,
    required this.category,
    required this.isRepetitive,
    required this.status,
  });
}
