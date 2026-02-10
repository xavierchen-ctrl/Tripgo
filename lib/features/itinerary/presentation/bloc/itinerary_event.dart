import 'package:equatable/equatable.dart';
import 'package:voyage_flow/features/itinerary/domain/entities/itinerary_item.dart';

abstract class ItineraryEvent extends Equatable {
  const ItineraryEvent();

  @override
  List<Object> get props => [];
}

class LoadItineraryItems extends ItineraryEvent {}

class AddItineraryItemEvent extends ItineraryEvent {
  final ItineraryItem item;

  const AddItineraryItemEvent(this.item);

  @override
  List<Object> get props => [item];
}

class DeleteItineraryItemEvent extends ItineraryEvent {
  final String id;

  const DeleteItineraryItemEvent(this.id);

  @override
  List<Object> get props => [id];
}

class UpdateItineraryItemEvent extends ItineraryEvent {
  final ItineraryItem item;

  const UpdateItineraryItemEvent(this.item);

  @override
  List<Object> get props => [item];
}
