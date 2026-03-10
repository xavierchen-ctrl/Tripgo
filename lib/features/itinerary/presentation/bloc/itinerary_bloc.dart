import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voyage_flow/core/usecases/usecase.dart';
import 'package:voyage_flow/features/itinerary/domain/usecases/itinerary_usecases.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_event.dart';
import 'package:voyage_flow/features/itinerary/presentation/bloc/itinerary_state.dart';

class ItineraryBloc extends Bloc<ItineraryEvent, ItineraryState> {
  final GetAllItineraryItems getAllItineraryItems;
  final AddItineraryItem addItineraryItem;
  final DeleteItineraryItem deleteItineraryItem;
  final UpdateItineraryItem updateItineraryItem;

  ItineraryBloc({
    required this.getAllItineraryItems,
    required this.addItineraryItem,
    required this.deleteItineraryItem,
    required this.updateItineraryItem,
  }) : super(ItineraryInitial()) {
    on<LoadItineraryItems>(_onLoadItineraryItems);
    on<AddItineraryItemEvent>(_onAddItineraryItem);
    on<DeleteItineraryItemEvent>(_onDeleteItineraryItem);
    on<UpdateItineraryItemEvent>(_onUpdateItineraryItem);
  }

  Future<void> _onLoadItineraryItems(
    LoadItineraryItems event,
    Emitter<ItineraryState> emit,
  ) async {
    emit(ItineraryLoading());
    try {
      final items = await getAllItineraryItems(NoParams());
      emit(ItineraryLoaded(items));
    } catch (e) {
      emit(ItineraryError(e.toString()));
    }
  }

  Future<void> _onAddItineraryItem(
    AddItineraryItemEvent event,
    Emitter<ItineraryState> emit,
  ) async {
    try {
      emit(ItineraryLoading());
      await addItineraryItem(event.item);
      add(LoadItineraryItems());
    } catch (e) {
      print('Error adding itinerary item: $e');
      emit(ItineraryError('新增行程失敗: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteItineraryItem(
    DeleteItineraryItemEvent event,
    Emitter<ItineraryState> emit,
  ) async {
    try {
      await deleteItineraryItem(event.id);
      add(LoadItineraryItems());
    } catch (e) {
      emit(ItineraryError(e.toString()));
    }
  }

  Future<void> _onUpdateItineraryItem(
    UpdateItineraryItemEvent event,
    Emitter<ItineraryState> emit,
  ) async {
    try {
      await updateItineraryItem(event.item);
      add(LoadItineraryItems());
    } catch (e) {
      emit(ItineraryError(e.toString()));
    }
  }
}
