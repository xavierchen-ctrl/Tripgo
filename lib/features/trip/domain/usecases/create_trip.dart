import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/trip.dart';
import '../repositories/trip_repository.dart';

class CreateTrip implements UseCase<Trip, CreateTripParams> {
  final TripRepository repository;

  CreateTrip(this.repository);

  @override
  Future<Trip> call(CreateTripParams params) async {
    final result = await repository.createTrip(params.trip);
    return result.fold(
      (failure) => throw Exception(failure.message),
      (trip) => trip,
    );
  }
}

class CreateTripParams extends Equatable {
  final Trip trip;

  const CreateTripParams({required this.trip});

  @override
  List<Object> get props => [trip];
}
