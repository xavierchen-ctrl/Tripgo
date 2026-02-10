import 'package:flutter/material.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';

class AddExpenseDialog extends StatefulWidget {
  final DateTime selectedDate;
  final Function(Expense) onAdd;

  const AddExpenseDialog({super.key, required this.selectedDate, required this.onAdd});

  @override
  State<AddExpenseDialog> createState() => _AddExpenseDialogState();
}

class _AddExpenseDialogState extends State<AddExpenseDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String? _selectedPayer;
  final List<String> _payers = ['Xavier', 'Jasper', 'Joe', 'Stephen'];

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('新增支出'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: '名稱'),
                validator: (value) => value?.isEmpty ?? true ? '請輸入名稱' : null,
              ),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: '金額'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) return '請輸入金額';
                  if (double.tryParse(value!) == null) return '請輸入有效的金額';
                  return null;
                },
              ),
              DropdownButtonFormField<String>(
                value: _selectedPayer,
                decoration: const InputDecoration(labelText: '付款人'),
                items: _payers.map((payer) {
                  return DropdownMenuItem(
                    value: payer,
                    child: Text(payer),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedPayer = value);
                },
                validator: (value) => value == null ? '請選擇付款人' : null,
              ),
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(labelText: '備註（選填）'),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              final expense = Expense(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: _nameController.text,
                amount: double.parse(_amountController.text),
                payer: _selectedPayer!,
                date: widget.selectedDate,
                note: _noteController.text.isEmpty ? null : _noteController.text,
              );
              widget.onAdd(expense);
              Navigator.pop(context);
            }
          },
          child: const Text('新增'),
        ),
      ],
    );
  }
}
