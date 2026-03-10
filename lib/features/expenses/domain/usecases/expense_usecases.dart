import 'package:dartz/dartz.dart';
import 'package:voyage_flow/core/errors/failures.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';
import 'package:voyage_flow/features/expenses/domain/repositories/expense_repository.dart';

class GetAllExpenses {
  final ExpenseRepository repository;

  GetAllExpenses(this.repository);

  Future<Either<Failure, List<Expense>>> call(String tripId) async {
    return await repository.getAllExpenses(tripId);
  }
}

class AddExpense {
  final ExpenseRepository repository;

  AddExpense(this.repository);

  Future<Either<Failure, void>> call(Expense expense) async {
    return await repository.addExpense(expense);
  }
}

class DeleteExpense {
  final ExpenseRepository repository;

  DeleteExpense(this.repository);

  Future<Either<Failure, void>> call(String id) async {
    return await repository.deleteExpense(id);
  }
}
