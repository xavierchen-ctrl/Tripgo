import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/trip_repository.dart';

class DeleteTrip implements UseCase<void, DeleteTripParams> {
  final TripRepository repository;

  DeleteTrip(this.repository);

  @override
  Future<void> call(DeleteTripParams params) async {
    final result = await repository.deleteTrip(params.id);
    return result.fold(
      (failure) => throw Exception(failure.message),
      (_) => null,
    );
  }
}

class DeleteTripParams extends Equatable {
  final String id;

  const DeleteTripParams({required this.id});

  @override
  List<Object> get props => [id];
}
