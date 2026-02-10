import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';

abstract class ItineraryRepository {
  Future<List<ItineraryItem>> getAllItineraryItems();
  Future<ItineraryItem> getItineraryItemById(String id);
  Future<void> addItineraryItem(ItineraryItem item);
  Future<void> updateItineraryItem(ItineraryItem item);
  Future<void> deleteItineraryItem(String id);
}
