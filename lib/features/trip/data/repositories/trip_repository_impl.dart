import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/trip.dart';
import '../../domain/repositories/trip_repository.dart';
import '../datasources/trip_firebase_data_source.dart';
import '../models/trip_model.dart';

class TripRepositoryImpl implements TripRepository {
  final TripFirebaseDataSource firebaseDataSource;

  TripRepositoryImpl({required this.firebaseDataSource});

  @override
  Future<Either<Failure, List<Trip>>> getAllTrips() async {
    try {
      final trips = await firebaseDataSource.getAllTrips();
      return Right(trips);
    } catch (e) {
      return Left(CacheFailure('Failed to get trips: $e'));
    }
  }

  @override
  Future<Either<Failure, Trip>> getTripById(String id) async {
    try {
      final trips = await firebaseDataSource.getAllTrips();
      final trip = trips.firstWhere((t) => t.id == id);
      return Right(trip);
    } catch (e) {
      return Left(CacheFailure('Failed to get trip: $e'));
    }
  }

  @override
  Future<Either<Failure, Trip>> createTrip(Trip trip) async {
    try {
      final tripModel = TripModel.fromEntity(trip);
      await firebaseDataSource.createTrip(tripModel);
      return Right(trip);
    } catch (e) {
      return Left(CacheFailure('Failed to create trip: $e'));
    }
  }

  @override
  Future<Either<Failure, Trip>> updateTrip(Trip trip) async {
    try {
      final tripModel = TripModel.fromEntity(trip);
      await firebaseDataSource.updateTrip(tripModel);
      return Right(trip);
    } catch (e) {
      return Left(CacheFailure('Failed to update trip: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTrip(String id) async {
    try {
      await firebaseDataSource.deleteTrip(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete trip: $e'));
    }
  }
}
