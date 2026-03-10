import 'package:dartz/dartz.dart';
import 'package:voyage_flow/core/errors/failures.dart';
import 'package:voyage_flow/features/expenses/data/datasources/expense_firebase_data_source.dart';
import 'package:voyage_flow/features/expenses/data/models/expense_model.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';
import 'package:voyage_flow/features/expenses/domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseFirebaseDataSource firebaseDataSource;

  ExpenseRepositoryImpl(this.firebaseDataSource);

  @override
  Future<Either<Failure, List<Expense>>> getAllExpenses(String tripId) async {
    try {
      final expenses = await firebaseDataSource.getAllExpenses(tripId);
      return Right(expenses);
    } catch (e) {
      return Left(CacheFailure('Failed to get expenses: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> addExpense(Expense expense) async {
    try {
      final model = ExpenseModel.fromEntity(expense);
      await firebaseDataSource.addExpense(model);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to add expense: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updateExpense(Expense expense) async {
    try {
      final model = ExpenseModel.fromEntity(expense);
      await firebaseDataSource.updateExpense(model);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to update expense: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteExpense(String id) async {
    try {
      await firebaseDataSource.deleteExpense(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete expense: $e'));
    }
  }
}
