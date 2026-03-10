import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ItineraryItem extends Equatable {
  final String id;
  final String tripId; // 關聯到 Trip
  final String title;
  final String? description;
  final DateTime startDate;
  final DateTime endDate;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final String location;
  final double? latitude;
  final double? longitude;

  const ItineraryItem({
    required this.id,
    required this.tripId,
    required this.title,
    this.description,
    required this.startDate,
    required this.endDate,
    this.startTime,
    this.endTime,
    required this.location,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [id, tripId, title, description, startDate, endDate, startTime, endTime, location, latitude, longitude];
}
