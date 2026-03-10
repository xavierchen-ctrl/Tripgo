import '../../../../core/usecases/usecase.dart';
import '../entities/trip.dart';
import '../repositories/trip_repository.dart';

class GetAllTrips implements UseCase<List<Trip>, NoParams> {
  final TripRepository repository;

  GetAllTrips(this.repository);

  @override
  Future<List<Trip>> call(NoParams params) async {
    final result = await repository.getAllTrips();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (trips) => trips,
    );
  }
}
