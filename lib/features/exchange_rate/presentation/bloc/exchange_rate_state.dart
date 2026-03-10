import 'package:equatable/equatable.dart';
import 'package:voyage_flow/features/exchange_rate/domain/entities/exchange_rate.dart';

abstract class ExchangeRateState extends Equatable {
  const ExchangeRateState();

  @override
  List<Object> get props => [];
}

class ExchangeRateInitial extends ExchangeRateState {}

class ExchangeRateLoading extends ExchangeRateState {}

class ExchangeRateLoaded extends ExchangeRateState {
  final ExchangeRate exchangeRate;

  const ExchangeRateLoaded(this.exchangeRate);

  @override
  List<Object> get props => [exchangeRate];
}

class CurrencyConverted extends ExchangeRateState {
  final double result;
  final String fromCurrency;
  final String toCurrency;
  final double amount;

  const CurrencyConverted({
    required this.result,
    required this.fromCurrency,
    required this.toCurrency,
    required this.amount,
  });

  @override
  List<Object> get props => [result, fromCurrency, toCurrency, amount];
}

class ExchangeRateError extends ExchangeRateState {
  final String message;

  const ExchangeRateError(this.message);

  @override
  List<Object> get props => [message];
}
