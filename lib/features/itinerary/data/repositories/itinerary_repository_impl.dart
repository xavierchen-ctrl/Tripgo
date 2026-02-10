import 'package:voyage_flow/features/itinerary/data/datasources/itinerary_firebase_data_source.dart';
import 'package:voyage_flow/features/itinerary/data/models/itinerary_item_model.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';
import 'package:voyage_flow/features/itinerary/domain/repositories/itinerary_repository.dart';

class ItineraryRepositoryImpl implements ItineraryRepository {
  final ItineraryFirebaseDataSource firebaseDataSource;

  ItineraryRepositoryImpl(this.firebaseDataSource);

  @override
  Future<List<ItineraryItem>> getAllItineraryItems() async {
    return await firebaseDataSource.getAllItineraryItems();
  }

  @override
  Future<ItineraryItem> getItineraryItemById(String id) async {
    return await firebaseDataSource.getItineraryItemById(id);
  }

  @override
  Future<void> addItineraryItem(ItineraryItem item) async {
    final model = ItineraryItemModel.fromEntity(item);
    await firebaseDataSource.addItineraryItem(model);
  }

  @override
  Future<void> updateItineraryItem(ItineraryItem item) async {
    final model = ItineraryItemModel.fromEntity(item);
    await firebaseDataSource.updateItineraryItem(model);
  }

  @override
  Future<void> deleteItineraryItem(String id) async {
    await firebaseDataSource.deleteItineraryItem(id);
  }
}
