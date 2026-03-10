import '../../domain/entities/trip.dart';

class TripModel extends Trip {
  const TripModel({
    required super.id,
    required super.name,
    required super.destination,
    required super.startDate,
    required super.endDate,
    super.description,
    required super.createdAt,
    required super.updatedAt,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    try {
      final now = DateTime.now();
      print('Parsing trip with data: $json');
      return TripModel(
        id: json['id'] as String,
        name: json['name'] as String? ?? 'Untitled Trip',
        destination: json['destination'] as String? ?? 'Unknown',
        startDate: json['startDate'] != null 
            ? DateTime.parse(json['startDate'] as String)
            : now,
        endDate: json['endDate'] != null
            ? DateTime.parse(json['endDate'] as String)
            : now,
        description: json['description'] as String?,
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'] as String)
            : now,
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'] as String)
            : now,
      );
    } catch (e) {
      print('Error in TripModel.fromJson: $e');
      print('JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'destination': destination,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory TripModel.fromEntity(Trip trip) {
    return TripModel(
      id: trip.id,
      name: trip.name,
      destination: trip.destination,
      startDate: trip.startDate,
      endDate: trip.endDate,
      description: trip.description,
      createdAt: trip.createdAt,
      updatedAt: trip.updatedAt,
    );
  }
}
