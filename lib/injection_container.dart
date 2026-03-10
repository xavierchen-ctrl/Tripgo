import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:voyage_flow/features/trip/data/datasources/trip_firebase_data_source.dart';
import 'package:voyage_flow/features/trip/data/repositories/trip_repository_impl.dart';
import 'package:voyage_flow/features/trip/domain/repositories/trip_repository.dart';
import 'package:voyage_flow/features/trip/domain/usecases/get_all_trips.dart';
import 'package:voyage_flow/features/trip/domain/usecases/create_trip.dart';
import 'package:voyage_flow/features/trip/domain/usecases/update_trip.dart';
import 'package:voyage_flow/features/trip/domain/usecases/delete_trip.dart';
import 'package:voyage_flow/features/trip/presentation/bloc/trip_bloc.dart';
import 'package:voyage_flow/features/itinerary/data/datasources/itinerary_firebase_data_source.dart';
import 'package:voyage_flow/features/itinerary/data/repositories/itinerary_repository_impl.dart';
import 'package:voyage_flow/features/itinerary/domain/repositories/itinerary_repository.dart';
import 'package:voyage_flow/features/itinerary/domain/usecases/itinerary_usecases.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_bloc.dart';
import 'package:voyage_flow/features/expenses/data/datasources/expense_firebase_data_source.dart';
import 'package:voyage_flow/features/expenses/data/repositories/expense_repository_impl.dart';
import 'package:voyage_flow/features/expenses/domain/repositories/expense_repository.dart';
import 'package:voyage_flow/features/expenses/domain/usecases/expense_usecases.dart';
import 'package:voyage_flow/features/expenses/presentation/bloc/expense_bloc.dart';
import 'package:voyage_flow/features/exchange_rate/data/datasources/exchange_rate_remote_data_source.dart';
import 'package:voyage_flow/features/exchange_rate/data/repositories/exchange_rate_repository_impl.dart';
import 'package:voyage_flow/features/exchange_rate/domain/repositories/exchange_rate_repository.dart';
import 'package:voyage_flow/features/exchange_rate/domain/usecases/exchange_rate_usecases.dart';
import 'package:voyage_flow/features/exchange_rate/presentation/bloc/exchange_rate_bloc.dart';
import 'package:voyage_flow/features/maps/services/maps_service.dart';
import 'package:voyage_flow/features/translator/services/translator_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Trip
  // Bloc
  sl.registerFactory(
    () => TripBloc(
      getAllTrips: sl(),
      createTrip: sl(),
      updateTrip: sl(),
      deleteTrip: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllTrips(sl()));
  sl.registerLazySingleton(() => CreateTrip(sl()));
  sl.registerLazySingleton(() => UpdateTrip(sl()));
  sl.registerLazySingleton(() => DeleteTrip(sl()));

  // Repository
  sl.registerLazySingleton<TripRepository>(
    () => TripRepositoryImpl(firebaseDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<TripFirebaseDataSource>(
    () => TripFirebaseDataSourceImpl(firestore: sl()),
  );

  // Features - Itinerary
  // Bloc
  sl.registerFactory(
    () => ItineraryBloc(
      getAllItineraryItems: sl(),
      addItineraryItem: sl(),
      deleteItineraryItem: sl(),
      updateItineraryItem: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllItineraryItems(sl()));
  sl.registerLazySingleton(() => AddItineraryItem(sl()));
  sl.registerLazySingleton(() => DeleteItineraryItem(sl()));
  sl.registerLazySingleton(() => UpdateItineraryItem(sl()));

  // Repository
  sl.registerLazySingleton<ItineraryRepository>(
    () => ItineraryRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton<ItineraryFirebaseDataSource>(
    () => ItineraryFirebaseDataSourceImpl(sl()),
  );

  // Features - Expenses
  // Bloc
  sl.registerFactory(
    () => ExpenseBloc(
      getAllExpenses: sl(),
      addExpense: sl(),
      deleteExpense: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAllExpenses(sl()));
  sl.registerLazySingleton(() => AddExpense(sl()));
  sl.registerLazySingleton(() => DeleteExpense(sl()));

  // Repository
  sl.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton<ExpenseFirebaseDataSource>(
    () => ExpenseFirebaseDataSourceImpl(sl()),
  );

  // Features - Exchange Rate
  // Bloc
  sl.registerFactory(
    () => ExchangeRateBloc(
      getExchangeRates: sl(),
      convertCurrency: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetExchangeRates(sl()));
  sl.registerLazySingleton(() => ConvertCurrency(sl()));

  // Repository
  sl.registerLazySingleton<ExchangeRateRepository>(
    () => ExchangeRateRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton<ExchangeRateRemoteDataSource>(
    () => ExchangeRateRemoteDataSourceImpl(sl()),
  );

  // Services
  sl.registerLazySingleton(() => MapsService());
  sl.registerLazySingleton(() => TranslatorService());

  // External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}
