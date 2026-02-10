import 'package:voyage_flow/features/exchange_rate/data/datasources/exchange_rate_remote_data_source.dart';
import 'package:voyage_flow/features/exchange_rate/domain/entities/exchange_rate.dart';
import 'package:voyage_flow/features/exchange_rate/domain/repositories/exchange_rate_repository.dart';

class ExchangeRateRepositoryImpl implements ExchangeRateRepository {
  final ExchangeRateRemoteDataSource remoteDataSource;

  ExchangeRateRepositoryImpl(this.remoteDataSource);

  @override
  Future<ExchangeRate> getExchangeRates(String baseCurrency) async {
    return await remoteDataSource.getExchangeRates(baseCurrency);
  }

  @override
  Future<double> convertCurrency(double amount, String from, String to) async {
    final rates = await remoteDataSource.getExchangeRates(from);
    return rates.convert(amount, from, to);
  }
}
