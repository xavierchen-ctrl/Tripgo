import 'package:voyage_flow/core/usecases/usecase.dart';
import 'package:voyage_flow/features/exchange_rate/domain/entities/exchange_rate.dart';
import 'package:voyage_flow/features/exchange_rate/domain/repositories/exchange_rate_repository.dart';

class GetExchangeRates implements UseCase<ExchangeRate, String> {
  final ExchangeRateRepository repository;

  GetExchangeRates(this.repository);

  @override
  Future<ExchangeRate> call(String baseCurrency) async {
    return await repository.getExchangeRates(baseCurrency);
  }
}

class ConvertCurrencyParams {
  final double amount;
  final String from;
  final String to;

  ConvertCurrencyParams({
    required this.amount,
    required this.from,
    required this.to,
  });
}

class ConvertCurrency implements UseCase<double, ConvertCurrencyParams> {
  final ExchangeRateRepository repository;

  ConvertCurrency(this.repository);

  @override
  Future<double> call(ConvertCurrencyParams params) async {
    return await repository.convertCurrency(
      params.amount,
      params.from,
      params.to,
    );
  }
}
