import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/trip_model.dart';

abstract class TripLocalDataSource {
  Future<List<TripModel>> getAllTrips();
  Future<TripModel> getTripById(String id);
  Future<TripModel> createTrip(TripModel trip);
  Future<TripModel> updateTrip(TripModel trip);
  Future<void> deleteTrip(String id);
}

class TripLocalDataSourceImpl implements TripLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String tripsKey = 'CACHED_TRIPS';

  TripLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<TripModel>> getAllTrips() async {
    final jsonString = sharedPreferences.getString(tripsKey);
    if (jsonString == null) {
      return [];
    }
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => TripModel.fromJson(json)).toList();
  }

  @override
  Future<TripModel> getTripById(String id) async {
    final trips = await getAllTrips();
    return trips.firstWhere((trip) => trip.id == id);
  }

  @override
  Future<TripModel> createTrip(TripModel trip) async {
    final trips = await getAllTrips();
    trips.add(trip);
    await _saveTrips(trips);
    return trip;
  }

  @override
  Future<TripModel> updateTrip(TripModel trip) async {
    final trips = await getAllTrips();
    final index = trips.indexWhere((t) => t.id == trip.id);
    if (index != -1) {
      trips[index] = trip;
      await _saveTrips(trips);
    }
    return trip;
  }

  @override
  Future<void> deleteTrip(String id) async {
    final trips = await getAllTrips();
    trips.removeWhere((trip) => trip.id == id);
    await _saveTrips(trips);
  }

  Future<void> _saveTrips(List<TripModel> trips) async {
    final jsonString = json.encode(
      trips.map((trip) => trip.toJson()).toList(),
    );
    await sharedPreferences.setString(tripsKey, jsonString);
  }
}
