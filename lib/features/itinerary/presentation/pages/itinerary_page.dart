import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_bloc.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_state.dart';
import 'package:voyage_flow/features/itinerary/presentation/widgets/itinerary_item_card.dart';
import 'package:voyage_flow/features/itinerary/presentation/widgets/add_itinerary_dialog.dart';
import 'package:intl/intl.dart';

class ItineraryPage extends StatefulWidget {
  const ItineraryPage({super.key});

  @override
  State<ItineraryPage> createState() => _ItineraryPageState();
}

class _ItineraryPageState extends State<ItineraryPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<DateTime> _dates = [];

  @override
  void initState() {
    super.initState();
    // 生成 4/9 到 4/15 的日期
    final startDate = DateTime(2026, 4, 9);
    for (int i = 0; i < 7; i++) {
      _dates.add(startDate.add(Duration(days: i)));
    }
    _tabController = TabController(length: _dates.length, vsync: this);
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
        title: const Text('我的行程'),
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
      body: BlocBuilder<ItineraryBloc, ItineraryState>(
        builder: (context, state) {
          if (state is ItineraryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ItineraryLoaded) {
            return TabBarView(
              controller: _tabController,
              children: _dates.map((date) {
                final dayItems = state.items.where((item) => _isSameDay(item.startDate, date)).toList();
                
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
              child: AddItineraryDialog(selectedDate: selectedDate),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
