import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_event.dart';

class AddItineraryDialog extends StatefulWidget {
  final DateTime selectedDate;
  final String tripId;
  
  const AddItineraryDialog({
    super.key, 
    required this.selectedDate,
    required this.tripId,
  });

  @override
  State<AddItineraryDialog> createState() => _AddItineraryDialogState();
}

class _AddItineraryDialogState extends State<AddItineraryDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  late DateTime _startDate;
  late DateTime _endDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  @override
  void initState() {
    super.initState();
    _startDate = widget.selectedDate;
    _endDate = widget.selectedDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('新增行程'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: '標題'),
                validator: (value) => value?.isEmpty ?? true ? '請輸入標題' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: '描述'),
                maxLines: 3,
              ),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: '地點'),
                validator: (value) => value?.isEmpty ?? true ? '請輸入地點' : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('開始時間'),
                subtitle: Text(_startTime != null ? _startTime!.format(context) : '點擊選擇時間'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: _startTime ?? TimeOfDay.now(),
                  );
                  if (time != null) {
                    setState(() => _startTime = time);
                  }
                },
              ),
              ListTile(
                title: const Text('結束時間'),
                subtitle: Text(_endTime != null ? _endTime!.format(context) : '點擊選擇時間'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: _endTime ?? (_startTime ?? TimeOfDay.now()),
                  );
                  if (time != null) {
                    setState(() => _endTime = time);
                  }
                },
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
              try {
                final item = ItineraryItem(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  tripId: widget.tripId,
                  title: _titleController.text.trim(),
                  description: _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
                  startDate: _startDate,
                  endDate: _endDate,
                  startTime: _startTime,
                  endTime: _endTime,
                  location: _locationController.text.trim(),
                );
                
                print('Creating itinerary item: ${item.title} for trip ${item.tripId}');
                context.read<ItineraryBloc>().add(AddItineraryItemEvent(item));
                Navigator.pop(context);
              } catch (e) {
                print('Error creating itinerary item: $e');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('新增失敗: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          },
          child: const Text('新增'),
        ),
      ],
    );
  }
}
