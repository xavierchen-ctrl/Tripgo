import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/expense_usecases.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final GetAllExpenses getAllExpenses;
  final AddExpense addExpense;
  final DeleteExpense deleteExpense;

  ExpenseBloc({
    required this.getAllExpenses,
    required this.addExpense,
    required this.deleteExpense,
  }) : super(ExpenseInitial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpenseEvent>(_onAddExpense);
    on<UpdateExpenseEvent>(_onUpdateExpense);
    on<DeleteExpenseEvent>(_onDeleteExpense);
  }

  Future<void> _onLoadExpenses(LoadExpenses event, Emitter<ExpenseState> emit) async {
    emit(ExpenseLoading());
    try {
      print('Loading expenses for trip: ${event.tripId}');
      final result = await getAllExpenses(event.tripId);
      result.fold(
        (failure) {
          print('Error loading expenses: ${failure.message}');
          emit(ExpenseError(failure.message));
        },
        (expenses) {
          print('Successfully loaded ${expenses.length} expenses');
          emit(ExpenseLoaded(expenses));
        },
      );
    } catch (e) {
      print('Exception in _onLoadExpenses: $e');
      emit(ExpenseError('無法載入記帳資料: ${e.toString()}'));
    }
  }

  Future<void> _onAddExpense(AddExpenseEvent event, Emitter<ExpenseState> emit) async {
    final result = await addExpense(event.expense);
    result.fold(
      (failure) => emit(ExpenseError(failure.message)),
      (_) => add(LoadExpenses(event.expense.tripId)),
    );
  }

  Future<void> _onUpdateExpense(UpdateExpenseEvent event, Emitter<ExpenseState> emit) async {
    // Update logic would go here if we implement UpdateExpense use case
    add(LoadExpenses(event.expense.tripId));
  }

  Future<void> _onDeleteExpense(DeleteExpenseEvent event, Emitter<ExpenseState> emit) async {
    final result = await deleteExpense(event.id);
    result.fold(
      (failure) => emit(ExpenseError(failure.message)),
      (_) => add(LoadExpenses(event.tripId)),
    );
  }
}
