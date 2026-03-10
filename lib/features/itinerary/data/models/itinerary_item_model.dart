import 'package:flutter/material.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';

class ItineraryItemModel extends ItineraryItem {
  const ItineraryItemModel({
    required super.id,
    required super.tripId,
    required super.title,
    super.description,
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
      tripId: json['tripId'] as String? ?? 'unknown', // 容錯處理
      title: json['title'] as String? ?? 'Untitled',
      description: json['description'] as String?,
      startDate: json['startDate'] != null 
          ? DateTime.parse(json['startDate'] as String)
          : DateTime.now(),
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : DateTime.now(),
      startTime: json['startTime'] != null ? TimeOfDay(hour: json['startTime']['hour'], minute: json['startTime']['minute']) : null,
      endTime: json['endTime'] != null ? TimeOfDay(hour: json['endTime']['hour'], minute: json['endTime']['minute']) : null,
      location: json['location'] as String? ?? 'Unknown',
      latitude: json['latitude'] as double?,
      longitude: json['longitude'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tripId': tripId,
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
      tripId: item.tripId,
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
