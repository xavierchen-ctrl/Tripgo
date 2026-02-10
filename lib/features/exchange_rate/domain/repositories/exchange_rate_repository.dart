import 'package:voyage_flow/features/exchange_rate/domain/entities/exchange_rate.dart';

abstract class ExchangeRateRepository {
  Future<ExchangeRate> getExchangeRates(String baseCurrency);
  Future<double> convertCurrency(double amount, String from, String to);
}
