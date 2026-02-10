import 'package:voyage_flow/features/expenses/data/models/expense_model.dart';

abstract class ExpenseLocalDataSource {
  Future<List<ExpenseModel>> getAllExpenses();
  Future<void> addExpense(ExpenseModel expense);
  Future<void> deleteExpense(String id);
}

class ExpenseLocalDataSourceImpl implements ExpenseLocalDataSource {
  final List<ExpenseModel> _expenses = [];

  @override
  Future<List<ExpenseModel>> getAllExpenses() async {
    return _expenses;
  }

  @override
  Future<void> addExpense(ExpenseModel expense) async {
    _expenses.add(expense);
  }

  @override
  Future<void> deleteExpense(String id) async {
    _expenses.removeWhere((expense) => expense.id == id);
  }
}
