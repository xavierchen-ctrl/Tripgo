import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage_flow/core/utils/helpers.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';
import 'package:voyage_flow/features/expenses/presentation/widgets/add_expense_dialog.dart';
import 'package:voyage_flow/features/expenses/presentation/widgets/edit_expense_dialog.dart';
import 'package:intl/intl.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> with SingleTickerProviderStateMixin {
  final List<Expense> _expenses = [];
  late TabController _tabController;
  final List<DateTime> _dates = [];
  static const String _storageKey = 'expenses';

  @override
  void initState() {
    super.initState();
    // 生成 4/9 到 4/15 的日期
    final startDate = DateTime(2026, 4, 9);
    for (int i = 0; i < 7; i++) {
      _dates.add(startDate.add(Duration(days: i)));
    }
    _tabController = TabController(length: _dates.length, vsync: this);
    _loadExpenses();
  }

  Future<void> _loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      setState(() {
        _expenses.clear();
        _expenses.addAll(jsonList.map((json) => Expense(
          id: json['id'],
          name: json['name'],
          amount: json['amount'].toDouble(),
          payer: json['payer'],
          date: DateTime.parse(json['date']),
          note: json['note'],
        )));
      });
    }
  }

  Future<void> _saveExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _expenses.map((expense) => {
      'id': expense.id,
      'name': expense.name,
      'amount': expense.amount,
      'payer': expense.payer,
      'date': expense.date.toIso8601String(),
      'note': expense.note,
    }).toList();
    await prefs.setString(_storageKey, json.encode(jsonList));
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
    setState(() {
      _expenses.add(expense);
    });
    _saveExpenses();
  }

  void _updateExpense(Expense updatedExpense) {
    setState(() {
      final index = _expenses.indexWhere((e) => e.id == updatedExpense.id);
      if (index != -1) {
        _expenses[index] = updatedExpense;
      }
    });
    _saveExpenses();
  }

  void _deleteExpense(String id) {
    setState(() {
      _expenses.removeWhere((e) => e.id == id);
    });
    _saveExpenses();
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
      body: TabBarView(
        controller: _tabController,
        children: _dates.map((date) {
          final dayExpenses = _expenses.where((expense) => _isSameDay(expense.date, date)).toList();
          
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
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final selectedDate = _dates[_tabController.index];
          showDialog(
            context: context,
            builder: (context) => AddExpenseDialog(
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
