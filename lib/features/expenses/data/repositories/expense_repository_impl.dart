import 'package:voyage_flow/features/expenses/data/datasources/expense_firebase_data_source.dart';
import 'package:voyage_flow/features/expenses/data/models/expense_model.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';
import 'package:voyage_flow/features/expenses/domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseFirebaseDataSource firebaseDataSource;

  ExpenseRepositoryImpl(this.firebaseDataSource);

  @override
  Future<List<Expense>> getAllExpenses() async {
    return await firebaseDataSource.getAllExpenses();
  }

  @override
  Future<void> addExpense(Expense expense) async {
    final model = ExpenseModel.fromEntity(expense);
    await firebaseDataSource.addExpense(model);
  }

  @override
  Future<void> deleteExpense(String id) async {
    await firebaseDataSource.deleteExpense(id);
  }

  @override
  Future<double> getTotalExpenses(String currency) async {
    final expenses = await firebaseDataSource.getAllExpenses();
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
}
