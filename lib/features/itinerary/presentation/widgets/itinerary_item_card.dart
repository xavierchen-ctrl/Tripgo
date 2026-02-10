import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/core/utils/helpers.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_event.dart';
import 'package:voyage_flow/features/itinerary/presentation/widgets/edit_itinerary_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

class ItineraryItemCard extends StatelessWidget {
  final ItineraryItem item;

  const ItineraryItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.place),
        ),
        title: Text(
          item.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            if (item.startTime != null && item.endTime != null) ...[
              Text('⏰ ${item.startTime!.format(context)} - ${item.endTime!.format(context)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
            ] else if (item.startTime != null) ...[
              Text('⏰ ${item.startTime!.format(context)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
            ],
            Text(item.location),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              tooltip: '編輯',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) => BlocProvider.value(
                    value: context.read<ItineraryBloc>(),
                    child: EditItineraryDialog(item: item),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.navigation),
              tooltip: '導航',
              onPressed: () async {
                final query = Uri.encodeComponent(item.location);
                final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              tooltip: '刪除',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('確認刪除'),
                    content: Text('確定要刪除「${item.title}」嗎？'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('取消'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<ItineraryBloc>().add(DeleteItineraryItemEvent(item.id));
                          Navigator.pop(dialogContext);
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
  }
}
