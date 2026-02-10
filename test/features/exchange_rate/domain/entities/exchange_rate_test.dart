import 'package:flutter_test/flutter_test.dart';
import 'package:voyage_flow/features/exchange_rate/domain/entities/exchange_rate.dart';

void main() {
  group('ExchangeRate', () {
    test('should convert currency correctly', () {
      final exchangeRate = ExchangeRate(
        baseCurrency: 'USD',
        rates: const {
          'USD': 1.0,
          'EUR': 0.85,
          'JPY': 110.0,
        },
        lastUpdated: DateTime.now(),
      );

      final result = exchangeRate.convert(100, 'USD', 'EUR');
      expect(result, 85.0);
    });

    test('should return same amount for same currency', () {
      final exchangeRate = ExchangeRate(
        baseCurrency: 'USD',
        rates: const {
          'USD': 1.0,
          'EUR': 0.85,
        },
        lastUpdated: DateTime.now(),
      );

      final result = exchangeRate.convert(100, 'USD', 'USD');
      expect(result, 100.0);
    });
  });
}
