import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';

class ExpenseModel extends Expense {
  const ExpenseModel({
    required super.id,
    required super.name,
    required super.amount,
    required super.payer,
    required super.date,
    super.note,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: (json['amount'] as num).toDouble(),
      payer: json['payer'] as String,
      date: DateTime.parse(json['date'] as String),
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'payer': payer,
      'date': date.toIso8601String(),
      'note': note,
    };
  }

  factory ExpenseModel.fromEntity(Expense expense) {
    return ExpenseModel(
      id: expense.id,
      name: expense.name,
      amount: expense.amount,
      payer: expense.payer,
      date: expense.date,
      note: expense.note,
    );
  }
}
