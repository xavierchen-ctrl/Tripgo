import 'package:flutter/material.dart';
import 'package:voyage_flow/features/expenses/domain/entities/expense.dart';

class EditExpenseDialog extends StatefulWidget {
  final Expense expense;
  final Function(Expense) onUpdate;

  const EditExpenseDialog({super.key, required this.expense, required this.onUpdate});

  @override
  State<EditExpenseDialog> createState() => _EditExpenseDialogState();
}

class _EditExpenseDialogState extends State<EditExpenseDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _amountController;
  late TextEditingController _noteController;
  late String? _selectedPayer;
  final List<String> _payers = ['Xavier', 'Jasper', 'Joe', 'Stephen'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.expense.name);
    _amountController = TextEditingController(text: widget.expense.amount.toString());
    _noteController = TextEditingController(text: widget.expense.note ?? '');
    _selectedPayer = widget.expense.payer;
  }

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
      title: const Text('編輯支出'),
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
              final updatedExpense = Expense(
                id: widget.expense.id,
                name: _nameController.text,
                amount: double.parse(_amountController.text),
                payer: _selectedPayer!,
                date: widget.expense.date,
                note: _noteController.text.isEmpty ? null : _noteController.text,
              );
              widget.onUpdate(updatedExpense);
              Navigator.pop(context);
            }
          },
          child: const Text('儲存'),
        ),
      ],
    );
  }
}
