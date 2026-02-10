import 'package:voyage_flow/core/usecases/usecase.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';
import 'package:voyage_flow/features/expenses/domain/repositories/expense_repository.dart';

class GetAllExpenses implements UseCase<List<Expense>, NoParams> {
  final ExpenseRepository repository;

  GetAllExpenses(this.repository);

  @override
  Future<List<Expense>> call(NoParams params) async {
    return await repository.getAllExpenses();
  }
}

class AddExpense implements UseCase<void, Expense> {
  final ExpenseRepository repository;

  AddExpense(this.repository);

  @override
  Future<void> call(Expense params) async {
    return await repository.addExpense(params);
  }
}

class DeleteExpense implements UseCase<void, String> {
  final ExpenseRepository repository;

  DeleteExpense(this.repository);

  @override
  Future<void> call(String params) async {
    return await repository.deleteExpense(params);
  }
}
