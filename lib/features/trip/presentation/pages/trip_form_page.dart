import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/trip.dart';
import '../bloc/trip_bloc.dart';
import '../bloc/trip_event.dart';

class TripFormPage extends StatefulWidget {
  final Trip? trip;

  const TripFormPage({super.key, this.trip});

  @override
  State<TripFormPage> createState() => _TripFormPageState();
}

class _TripFormPageState extends State<TripFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _destinationController;
  late TextEditingController _descriptionController;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.trip?.name ?? '');
    _destinationController =
        TextEditingController(text: widget.trip?.destination ?? '');
    _descriptionController =
        TextEditingController(text: widget.trip?.description ?? '');
    _startDate = widget.trip?.startDate;
    _endDate = widget.trip?.endDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _destinationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.trip != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? '編輯旅程' : '新增旅程'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: '旅程名稱',
                  hintText: '例如：春季日本之旅',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '請輸入旅程名稱';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _destinationController,
                decoration: const InputDecoration(
                  labelText: '目的地',
                  hintText: '例如：大阪',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '請輸入目的地';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('開始日期'),
                subtitle: Text(
                  _startDate != null
                      ? DateFormat('yyyy/MM/dd').format(_startDate!)
                      : '請選擇開始日期',
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _startDate ?? DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (date != null) {
                    setState(() {
                      _startDate = date;
                      if (_endDate != null && _endDate!.isBefore(date)) {
                        _endDate = date;
                      }
                    });
                  }
                },
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('結束日期'),
                subtitle: Text(
                  _endDate != null
                      ? DateFormat('yyyy/MM/dd').format(_endDate!)
                      : '請選擇結束日期',
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _endDate ?? _startDate ?? DateTime.now(),
                    firstDate: _startDate ?? DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (date != null) {
                    setState(() {
                      _endDate = date;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: '描述（選填）',
                  hintText: '添加旅程的額外說明...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _saveTrip,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    isEdit ? '更新旅程' : '新增旅程',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveTrip() {
    if (_formKey.currentState!.validate()) {
      if (_startDate == null || _endDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('請選擇開始和結束日期')),
        );
        return;
      }

      final now = DateTime.now();
      final trip = Trip(
        id: widget.trip?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        destination: _destinationController.text,
        startDate: _startDate!,
        endDate: _endDate!,
        description: _descriptionController.text.isEmpty
            ? null
            : _descriptionController.text,
        createdAt: widget.trip?.createdAt ?? now,
        updatedAt: now,
      );

      if (widget.trip != null) {
        context.read<TripBloc>().add(UpdateTripEvent(trip));
      } else {
        context.read<TripBloc>().add(CreateTripEvent(trip));
      }

      Navigator.pop(context);
    }
  }
}
