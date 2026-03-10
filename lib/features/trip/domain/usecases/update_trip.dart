import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/trip.dart';
import '../repositories/trip_repository.dart';

class UpdateTrip implements UseCase<Trip, UpdateTripParams> {
  final TripRepository repository;

  UpdateTrip(this.repository);

  @override
  Future<Trip> call(UpdateTripParams params) async {
    final result = await repository.updateTrip(params.trip);
    return result.fold(
      (failure) => throw Exception(failure.message),
      (trip) => trip,
    );
  }
}

class UpdateTripParams extends Equatable {
  final Trip trip;

  const UpdateTripParams({required this.trip});

  @override
  List<Object> get props => [trip];
}
