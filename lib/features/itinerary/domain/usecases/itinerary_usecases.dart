import 'package:voyage_flow/core/usecases/usecase.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';
import 'package:voyage_flow/features/itinerary/domain/repositories/itinerary_repository.dart';

class GetAllItineraryItems implements UseCase<List<ItineraryItem>, NoParams> {
  final ItineraryRepository repository;

  GetAllItineraryItems(this.repository);

  @override
  Future<List<ItineraryItem>> call(NoParams params) async {
    return await repository.getAllItineraryItems();
  }
}

class AddItineraryItem implements UseCase<void, ItineraryItem> {
  final ItineraryRepository repository;

  AddItineraryItem(this.repository);

  @override
  Future<void> call(ItineraryItem params) async {
    return await repository.addItineraryItem(params);
  }
}

class DeleteItineraryItem implements UseCase<void, String> {
  final ItineraryRepository repository;

  DeleteItineraryItem(this.repository);

  @override
  Future<void> call(String params) async {
    return await repository.deleteItineraryItem(params);
  }
}

class UpdateItineraryItem implements UseCase<void, ItineraryItem> {
  final ItineraryRepository repository;

  UpdateItineraryItem(this.repository);

  @override
  Future<void> call(ItineraryItem params) async {
    return await repository.updateItineraryItem(params);
  }
}
