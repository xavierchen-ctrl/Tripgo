import 'package:flutter/material.dart';
import '../../../expenses/presentation/pages/expense_page.dart';
import '../../../exchange_rate/presentation/pages/exchange_rate_page.dart';
import '../../../itinerary/presentation/pages/itinerary_page.dart';
import '../../../translator/presentation/pages/translator_page.dart';
import '../../domain/entities/trip.dart';

class TripDetailPage extends StatefulWidget {
  final Trip trip;

  const TripDetailPage({
    super.key,
    required this.trip,
  });

  @override
  State<TripDetailPage> createState() => _TripDetailPageState();
}

class _TripDetailPageState extends State<TripDetailPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      ItineraryPage(trip: widget.trip),
      ExpensePage(trip: widget.trip),
      const ExchangeRatePage(),
      const TranslatorPage(),
    ];

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: '行程',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet),
            label: '記帳',
          ),
          NavigationDestination(
            icon: Icon(Icons.currency_exchange_outlined),
            selectedIcon: Icon(Icons.currency_exchange),
            label: '匯率',
          ),
          NavigationDestination(
            icon: Icon(Icons.translate_outlined),
            selectedIcon: Icon(Icons.translate),
            label: '翻譯',
          ),
        ],
      ),
    );
  }
}
