import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_event.dart';

class EditItineraryDialog extends StatefulWidget {
  final ItineraryItem item;

  const EditItineraryDialog({super.key, required this.item});

  @override
  State<EditItineraryDialog> createState() => _EditItineraryDialogState();
}

class _EditItineraryDialogState extends State<EditItineraryDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _locationController;
  late DateTime _startDate;
  late DateTime _endDate;
  late TimeOfDay? _startTime;
  late TimeOfDay? _endTime;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.item.title);
    _descriptionController = TextEditingController(text: widget.item.description);
    _locationController = TextEditingController(text: widget.item.location);
    _startDate = widget.item.startDate;
    _endDate = widget.item.endDate;
    _startTime = widget.item.startTime;
    _endTime = widget.item.endTime;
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
      title: const Text('編輯行程'),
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
              final updatedItem = ItineraryItem(
                id: widget.item.id,
                tripId: widget.item.tripId,
                title: _titleController.text,
                description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
                startDate: _startDate,
                endDate: _endDate,
                startTime: _startTime,
                endTime: _endTime,
                location: _locationController.text,
                latitude: widget.item.latitude,
                longitude: widget.item.longitude,
              );
              context.read<ItineraryBloc>().add(UpdateItineraryItemEvent(updatedItem));
              Navigator.pop(context);
            }
          },
          child: const Text('儲存'),
        ),
      ],
    );
  }
}
