import 'package:dio/dio.dart';
import 'package:voyage_flow/core/constants/api_constants.dart';
import 'package:voyage_flow/features/exchange_rate/data/models/exchange_rate_model.dart';

abstract class ExchangeRateRemoteDataSource {
  Future<ExchangeRateModel> getExchangeRates(String baseCurrency);
}

class ExchangeRateRemoteDataSourceImpl implements ExchangeRateRemoteDataSource {
  final Dio dio;

  ExchangeRateRemoteDataSourceImpl(this.dio);

  @override
  Future<ExchangeRateModel> getExchangeRates(String baseCurrency) async {
    try {
      final response = await dio.get(
        '${ApiConstants.exchangeRateBaseUrl}$baseCurrency',
      );
      
      return ExchangeRateModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to fetch exchange rates: $e');
    }
  }
}
