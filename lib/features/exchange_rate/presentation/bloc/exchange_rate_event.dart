import 'package:equatable/equatable.dart';

abstract class ExchangeRateEvent extends Equatable {
  const ExchangeRateEvent();

  @override
  List<Object> get props => [];
}

class GetExchangeRatesEvent extends ExchangeRateEvent {
  final String baseCurrency;

  const GetExchangeRatesEvent(this.baseCurrency);

  @override
  List<Object> get props => [baseCurrency];
}

class ConvertCurrencyEvent extends ExchangeRateEvent {
  final double amount;
  final String fromCurrency;
  final String toCurrency;

  const ConvertCurrencyEvent({
    required this.amount,
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  List<Object> get props => [amount, fromCurrency, toCurrency];
}
