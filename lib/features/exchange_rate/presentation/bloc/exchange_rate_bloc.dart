import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/features/exchange_rate/domain/usecases/exchange_rate_usecases.dart';
import 'package:voyage_flow/features/exchange_rate/presentation/bloc/exchange_rate_event.dart';
import 'package:voyage_flow/features/exchange_rate/presentation/bloc/exchange_rate_state.dart';

class ExchangeRateBloc extends Bloc<ExchangeRateEvent, ExchangeRateState> {
  final GetExchangeRates getExchangeRates;
  final ConvertCurrency convertCurrency;

  ExchangeRateBloc({
    required this.getExchangeRates,
    required this.convertCurrency,
  }) : super(ExchangeRateInitial()) {
    on<GetExchangeRatesEvent>(_onGetExchangeRates);
    on<ConvertCurrencyEvent>(_onConvertCurrency);
  }

  Future<void> _onGetExchangeRates(
    GetExchangeRatesEvent event,
    Emitter<ExchangeRateState> emit,
  ) async {
    emit(ExchangeRateLoading());
    try {
      final result = await getExchangeRates(event.baseCurrency);
      emit(ExchangeRateLoaded(result));
    } catch (e) {
      emit(ExchangeRateError('無法取得匯率資料: $e'));
    }
  }

  Future<void> _onConvertCurrency(
    ConvertCurrencyEvent event,
    Emitter<ExchangeRateState> emit,
  ) async {
    emit(ExchangeRateLoading());
    try {
      final result = await convertCurrency(
        ConvertCurrencyParams(
          amount: event.amount,
          from: event.fromCurrency,
          to: event.toCurrency,
        ),
      );
      emit(CurrencyConverted(
        result: result,
        fromCurrency: event.fromCurrency,
        toCurrency: event.toCurrency,
        amount: event.amount,
      ));
    } catch (e) {
      emit(ExchangeRateError('無法轉換貨幣: $e'));
    }
  }
}
