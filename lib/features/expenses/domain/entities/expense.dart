import 'package:equatable/equatable.dart';

class Expense extends Equatable {
  final String id;
  final String tripId;
  final String name;
  final double amount;
  final String payer;
  final DateTime date;
  final String? note;

  const Expense({
    required this.id,
    required this.tripId,
    required this.name,
    required this.amount,
    required this.payer,
    required this.date,
    this.note,
  });

  @override
  List<Object?> get props => [id, tripId, name, amount, payer, date, note];
}
