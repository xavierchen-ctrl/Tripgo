import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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
  List<String> _payers = ['Xavier', 'Hazel', 'Jasper', 'Joe', 'Stephen'];
  static const String _payersCollection = 'settings';
  static const String _payersDoc = 'payers';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.expense.name);
    _amountController = TextEditingController(text: widget.expense.amount.toString());
    _noteController = TextEditingController(text: widget.expense.note ?? '');
    _selectedPayer = widget.expense.payer;
    _loadPayers();
  }

  Future<void> _loadPayers() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection(_payersCollection)
          .doc(_payersDoc)
          .get();
      
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        if (data['list'] != null) {
          setState(() {
            _payers = List<String>.from(data['list']);
          });
        }
      }
    } catch (e) {
      // Keep default payers if load fails
    }
  }

  Future<void> _savePayers() async {
    try {
      await FirebaseFirestore.instance
          .collection(_payersCollection)
          .doc(_payersDoc)
          .set({'list': _payers});
    } catch (e) {
      // Handle error
    }
  }

  void _showManagePayersDialog() {
    final addController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('管理付款人'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: addController,
                      decoration: const InputDecoration(
                        labelText: '新增付款人',
                        hintText: '輸入名稱',
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.white),
                    onPressed: () {
                      if (addController.text.isNotEmpty) {
                        setState(() {
                          _payers.add(addController.text);
                        });
                        _savePayers();
                        addController.clear();
                        Navigator.pop(dialogContext);
                        _showManagePayersDialog();
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _payers.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(_payers[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            _payers.removeAt(index);
                          });
                          _savePayers();
                          Navigator.pop(dialogContext);
                          _showManagePayersDialog();
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('完成'),
          ),
        ],
      ),
    );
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
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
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
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings),
                    tooltip: '管理付款人',
                    onPressed: _showManagePayersDialog,
                  ),
                ],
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
                tripId: widget.expense.tripId,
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
