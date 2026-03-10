import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/trip_model.dart';

abstract class TripFirebaseDataSource {
  Future<List<TripModel>> getAllTrips();
  Future<void> createTrip(TripModel trip);
  Future<void> updateTrip(TripModel trip);
  Future<void> deleteTrip(String id);
}

class TripFirebaseDataSourceImpl implements TripFirebaseDataSource {
  final FirebaseFirestore firestore;
  static const String collectionName = 'trips';

  TripFirebaseDataSourceImpl({required this.firestore});

  @override
  Future<List<TripModel>> getAllTrips() async {
    try {
      print('Fetching trips from Firestore...');
      final snapshot = await firestore
          .collection(collectionName)
          .orderBy('startDate', descending: true)
          .get();
      
      print('Fetched ${snapshot.docs.length} trips');
      final trips = snapshot.docs
          .map((doc) {
            try {
              return TripModel.fromJson({...doc.data(), 'id': doc.id});
            } catch (e) {
              print('Error parsing trip ${doc.id}: $e');
              rethrow;
            }
          })
          .toList();
      print('Successfully parsed all trips');
      return trips;
    } catch (e) {
      print('Error in getAllTrips: $e');
      throw Exception('Failed to load trips: $e');
    }
  }

  @override
  Future<void> createTrip(TripModel trip) async {
    try {
      final now = DateTime.now();
      await firestore.collection(collectionName).doc(trip.id).set({
        'name': trip.name,
        'destination': trip.destination,
        'startDate': trip.startDate.toIso8601String(),
        'endDate': trip.endDate.toIso8601String(),
        'description': trip.description,
        'createdAt': (trip.createdAt ?? now).toIso8601String(),
        'updatedAt': (trip.updatedAt ?? now).toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to create trip: $e');
    }
  }

  @override
  Future<void> updateTrip(TripModel trip) async {
    try {
      await firestore.collection(collectionName).doc(trip.id).update({
        'name': trip.name,
        'destination': trip.destination,
        'startDate': trip.startDate.toIso8601String(),
        'endDate': trip.endDate.toIso8601String(),
        'description': trip.description,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to update trip: $e');
    }
  }

  @override
  Future<void> deleteTrip(String id) async {
    try {
      await firestore.collection(collectionName).doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete trip: $e');
    }
  }
}
