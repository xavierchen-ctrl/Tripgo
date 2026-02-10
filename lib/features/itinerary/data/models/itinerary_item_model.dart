import 'package:flutter/material.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';

class ItineraryItemModel extends ItineraryItem {
  const ItineraryItemModel({
    required super.id,
    required super.title,
    required super.description,
    required super.startDate,
    required super.endDate,
    super.startTime,
    super.endTime,
    required super.location,
    super.latitude,
    super.longitude,
  });

  factory ItineraryItemModel.fromJson(Map<String, dynamic> json) {
    return ItineraryItemModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      startTime: json['startTime'] != null ? TimeOfDay(hour: json['startTime']['hour'], minute: json['startTime']['minute']) : null,
      endTime: json['endTime'] != null ? TimeOfDay(hour: json['endTime']['hour'], minute: json['endTime']['minute']) : null,
      location: json['location'] as String,
      latitude: json['latitude'] as double?,
      longitude: json['longitude'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'startTime': startTime != null ? {'hour': startTime!.hour, 'minute': startTime!.minute} : null,
      'endTime': endTime != null ? {'hour': endTime!.hour, 'minute': endTime!.minute} : null,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory ItineraryItemModel.fromEntity(ItineraryItem item) {
    return ItineraryItemModel(
      id: item.id,
      title: item.title,
      description: item.description,
      startDate: item.startDate,
      endDate: item.endDate,
      startTime: item.startTime,
      endTime: item.endTime,
      location: item.location,
      latitude: item.latitude,
      longitude: item.longitude,
    );
  }
}
