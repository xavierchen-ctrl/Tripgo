import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';
import 'package:voyage_flow/features/expenses/presentation/bloc/expense_bloc.dart';
import 'package:voyage_flow/features/expenses/presentation/bloc/expense_event.dart';
import 'package:voyage_flow/features/expenses/presentation/bloc/expense_state.dart';
import 'package:voyage_flow/features/expenses/presentation/widgets/add_expense_dialog.dart';
import 'package:voyage_flow/features/expenses/presentation/widgets/edit_expense_dialog.dart';
import 'package:voyage_flow/features/trip/domain/entities/trip.dart';
import 'package:intl/intl.dart';

class ExpensePage extends StatefulWidget {
  final Trip trip;
  
  const ExpensePage({super.key, required this.trip});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<DateTime> _dates = [];

  @override
  void initState() {
    super.initState();
    // 根據旅程日期生成日期列表
    final startDate = widget.trip.startDate;
    final endDate = widget.trip.endDate;
    final duration = endDate.difference(startDate).inDays + 1;
    for (int i = 0; i < duration; i++) {
      _dates.add(startDate.add(Duration(days: i)));
    }
    _tabController = TabController(length: _dates.length, vsync: this);
    context.read<ExpenseBloc>().add(LoadExpenses(widget.trip.id));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month && date1.day == date2.day;
  }

  void _addExpense(Expense expense) {
    context.read<ExpenseBloc>().add(AddExpenseEvent(expense));
  }

  void _updateExpense(Expense updatedExpense) {
    context.read<ExpenseBloc>().add(UpdateExpenseEvent(updatedExpense));
  }

  void _deleteExpense(String id) {
    context.read<ExpenseBloc>().add(DeleteExpenseEvent(id, widget.trip.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('記帳本'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabAlignment: TabAlignment.fill,
          labelPadding: EdgeInsets.zero,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: _dates.map((date) {
            return Tab(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(DateFormat('M/d').format(date), style: const TextStyle(fontSize: 12)),
                  Text(DateFormat('E', 'zh_TW').format(date), style: const TextStyle(fontSize: 10)),
                ],
              ),
            );
          }).toList(),
        ),
      ),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ExpenseError) {
            return Center(child: Text(state.message));
          } else if (state is ExpenseLoaded) {
            return TabBarView(
              controller: _tabController,
              children: _dates.map((date) {
                final dayExpenses = state.expenses
                    .where((expense) => _isSameDay(expense.date, date))
                    .toList();
                
                if (dayExpenses.isEmpty) {
                  return Center(
                    child: Text('${DateFormat('M月d日').format(date)}\n尚無支出記錄'),
                  );
                }
                
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: dayExpenses.length,
                  itemBuilder: (context, index) {
                    final expense = dayExpenses[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(expense.payer[0].toUpperCase()),
                        ),
                        title: Text(expense.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('付款人: ${expense.payer}'),
                            if (expense.note != null) ...[
                              const SizedBox(height: 4),
                              Text('備註: ${expense.note}', style: const TextStyle(fontSize: 12)),
                            ],
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '\$${expense.amount.toStringAsFixed(0)}',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                              tooltip: '編輯',
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => EditExpenseDialog(
                                    expense: expense,
                                    onUpdate: _updateExpense,
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                              tooltip: '刪除',
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('確認刪除'),
                                    content: Text('確定要刪除「${expense.name}」嗎？'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('取消'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          _deleteExpense(expense.id);
                                          Navigator.pop(context);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          foregroundColor: Colors.white,
                                        ),
                                        child: const Text('刪除'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final selectedDate = _dates[_tabController.index];
          showDialog(
            context: context,
            builder: (context) => AddExpenseDialog(
              tripId: widget.trip.id,
              selectedDate: selectedDate,
              onAdd: _addExpense,
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
