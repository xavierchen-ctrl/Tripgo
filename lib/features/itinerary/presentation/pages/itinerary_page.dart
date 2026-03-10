import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_event.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_state.dart';
import 'package:voyage_flow/features/itinerary/presentation/widgets/itinerary_item_card.dart';
import 'package:voyage_flow/features/itinerary/presentation/widgets/add_itinerary_dialog.dart';
import 'package:voyage_flow/features/trip/domain/entities/trip.dart';
import 'package:intl/intl.dart';

class ItineraryPage extends StatefulWidget {
  final Trip trip;
  
  const ItineraryPage({super.key, required this.trip});

  @override
  State<ItineraryPage> createState() => _ItineraryPageState();
}

class _ItineraryPageState extends State<ItineraryPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<DateTime> _dates = [];

  @override
  void initState() {
    super.initState();
    // 根據 Trip 的日期範圍生成日期列表
    final startDate = widget.trip.startDate;
    final endDate = widget.trip.endDate;
    final dayCount = endDate.difference(startDate).inDays + 1;
    
    for (int i = 0; i < dayCount; i++) {
      _dates.add(startDate.add(Duration(days: i)));
    }
    _tabController = TabController(length: _dates.length, vsync: this);
    
    // 加載行程項目
    context.read<ItineraryBloc>().add(LoadItineraryItems());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month && date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trip.destination),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabAlignment: TabAlignment.fill,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelPadding: EdgeInsets.zero,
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
      body: BlocConsumer<ItineraryBloc, ItineraryState>(
        listener: (context, state) {
          if (state is ItineraryError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ItineraryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ItineraryLoaded) {
            return TabBarView(
              controller: _tabController,
              children: _dates.map((date) {
                // 根據 tripId 和日期過濾行程項目
                final dayItems = state.items
                    .where((item) => item.tripId == widget.trip.id && _isSameDay(item.startDate, date))
                    .toList();
                
                if (dayItems.isEmpty) {
                  return Center(
                    child: Text('${DateFormat('M月d日').format(date)}\n尚無行程'),
                  );
                }
                
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: dayItems.length,
                  itemBuilder: (context, index) {
                    return ItineraryItemCard(item: dayItems[index]);
                  },
                );
              }).toList(),
            );
          } else if (state is ItineraryError) {
            return Center(child: Text('錯誤: ${state.message}'));
          }
          return const Center(child: Text('開始規劃您的旅程！'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final selectedDate = _dates[_tabController.index];
          showDialog(
            context: context,
            builder: (dialogContext) => BlocProvider.value(
              value: context.read<ItineraryBloc>(),
              child: AddItineraryDialog(
                selectedDate: selectedDate,
                tripId: widget.trip.id,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
