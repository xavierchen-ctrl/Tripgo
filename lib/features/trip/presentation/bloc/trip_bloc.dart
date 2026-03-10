import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/create_trip.dart';
import '../../domain/usecases/delete_trip.dart';
import '../../domain/usecases/get_all_trips.dart';
import '../../domain/usecases/update_trip.dart';
import 'trip_event.dart';
import 'trip_state.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  final GetAllTrips getAllTrips;
  final CreateTrip createTrip;
  final UpdateTrip updateTrip;
  final DeleteTrip deleteTrip;

  TripBloc({
    required this.getAllTrips,
    required this.createTrip,
    required this.updateTrip,
    required this.deleteTrip,
  }) : super(TripInitial()) {
    on<LoadTrips>(_onLoadTrips);
    on<CreateTripEvent>(_onCreateTrip);
    on<UpdateTripEvent>(_onUpdateTrip);
    on<DeleteTripEvent>(_onDeleteTrip);
  }

  Future<void> _onLoadTrips(LoadTrips event, Emitter<TripState> emit) async {
    emit(TripLoading());
    try {
      print('Loading trips...');
      final trips = await getAllTrips(NoParams());
      print('Loaded ${trips.length} trips');
      emit(TripLoaded(trips));
    } catch (e) {
      print('Error loading trips: $e');
      emit(TripError('無法載入旅程: ${e.toString()}'));
    }
  }

  Future<void> _onCreateTrip(
      CreateTripEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    try {
      print('Creating trip: ${event.trip.name}');
      await createTrip(CreateTripParams(trip: event.trip));
      final trips = await getAllTrips(NoParams());
      print('Trip created successfully');
      emit(TripLoaded(trips));
    } catch (e) {
      print('Error creating trip: $e');
      emit(TripError('無法建立旅程: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateTrip(
      UpdateTripEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    try {
      print('Updating trip: ${event.trip.name}');
      await updateTrip(UpdateTripParams(trip: event.trip));
      final trips = await getAllTrips(NoParams());
      print('Trip updated successfully');
      emit(TripLoaded(trips));
    } catch (e) {
      print('Error updating trip: $e');
      emit(TripError('無法更新旅程: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteTrip(
      DeleteTripEvent event, Emitter<TripState> emit) async {
    emit(TripLoading());
    try {
      print('Deleting trip: ${event.id}');
      await deleteTrip(DeleteTripParams(id: event.id));
      final trips = await getAllTrips(NoParams());
      print('Trip deleted successfully');
      emit(TripLoaded(trips));
    } catch (e) {
      print('Error deleting trip: $e');
      emit(TripError('無法刪除旅程: ${e.toString()}'));
    }
  }
}
