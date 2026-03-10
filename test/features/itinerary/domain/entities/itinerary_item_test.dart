import 'package:flutter_test/flutter_test.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';

void main() {
  group('ItineraryItem', () {
    test('should create itinerary item with correct properties', () {
      final item = ItineraryItem(
        id: '1',
        tripId: 'trip1',
        title: 'Test Trip',
        description: 'Test Description',
        startDate: DateTime(2024, 1, 1),
        endDate: DateTime(2024, 1, 5),
        location: 'Tokyo',
        latitude: 35.6762,
        longitude: 139.6503,
      );

      expect(item.id, '1');
      expect(item.tripId, 'trip1');
      expect(item.title, 'Test Trip');
      expect(item.location, 'Tokyo');
    });

    test('should support equality comparison', () {
      final item1 = ItineraryItem(
        id: '1',
        tripId: 'trip1',
        title: 'Test',
        description: 'Desc',
        startDate: DateTime(2024, 1, 1),
        endDate: DateTime(2024, 1, 5),
        location: 'Tokyo',
      );

      final item2 = ItineraryItem(
        id: '1',
        tripId: 'trip1',
        title: 'Test',
        description: 'Desc',
        startDate: DateTime(2024, 1, 1),
        endDate: DateTime(2024, 1, 5),
        location: 'Tokyo',
      );

      expect(item1, equals(item2));
    });
  });
}
