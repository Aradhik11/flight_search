import 'package:flight_search/injection_container.dart' as di;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/flight.dart';
import '../../domain/usecases/get_flights.dart';
import '../../domain/usecases/toggle_favorite_flight.dart';

// Search form state
class SearchFormState {
  final String departure;
  final String arrival;
  final DateTime selectedDate;

  const SearchFormState({
    required this.departure,
    required this.arrival,
    required this.selectedDate,
  });

  SearchFormState copyWith({
    String? departure,
    String? arrival,
    DateTime? selectedDate,
  }) {
    return SearchFormState(
      departure: departure ?? this.departure,
      arrival: arrival ?? this.arrival,
      selectedDate: selectedDate ?? this.selectedDate,
    );
  }
}

// Search form provider
class SearchFormNotifier extends StateNotifier<SearchFormState> {
  SearchFormNotifier()
      : super(SearchFormState(
          departure: '',
          arrival: '',
          selectedDate: DateTime.now(),
        ));

  void updateDeparture(String departure) {
    state = state.copyWith(departure: departure);
  }

  void updateArrival(String arrival) {
    state = state.copyWith(arrival: arrival);
  }

  void updateDate(DateTime date) {
    state = state.copyWith(selectedDate: date);
  }
}

final searchFormProvider = StateNotifierProvider<SearchFormNotifier, SearchFormState>(
  (ref) => SearchFormNotifier(),
);

// Flight search state
enum FlightSearchStatus { initial, loading, success, error }

class FlightSearchState {
  final FlightSearchStatus status;
  final List<Flight> flights;
  final String? errorMessage;

  const FlightSearchState({
    required this.status,
    required this.flights,
    this.errorMessage,
  });

  FlightSearchState copyWith({
    FlightSearchStatus? status,
    List<Flight>? flights,
    String? errorMessage,
  }) {
    return FlightSearchState(
      status: status ?? this.status,
      flights: flights ?? this.flights,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// Flight search provider
class FlightSearchNotifier extends StateNotifier<FlightSearchState> {
  final GetFlights _getFlights;
  final ToggleFavoriteFlight _toggleFavoriteFlight;

  FlightSearchNotifier(
    this._getFlights,
    this._toggleFavoriteFlight,
  ) : super(const FlightSearchState(
          status: FlightSearchStatus.initial,
          flights: [],
        ));

  Future<void> searchFlights({
    required String departure,
    required String arrival,
    required String date,
  }) async {
    state = state.copyWith(status: FlightSearchStatus.loading);

    final result = await _getFlights(FlightSearchParams(
      departure: departure,
      arrival: arrival,
      date: date,
    ));

    result.fold(
      (failure) => state = state.copyWith(
        status: FlightSearchStatus.error,
        errorMessage: failure.message,
      ),
      (flights) => state = state.copyWith(
        status: FlightSearchStatus.success,
        flights: flights,
      ),
    );
  }

  Future<void> toggleFavorite(Flight flight) async {
    final result = await _toggleFavoriteFlight(flight);
    
    result.fold(
      (failure) {
        // Handle error if needed
      },
      (_) {
        // Update the flight in the current list
        final updatedFlights = state.flights.map((f) {
          if (f.flightNumber == flight.flightNumber) {
            return f.copyWith(isFavorite: !f.isFavorite);
          }
          return f;
        }).toList();
        
        state = state.copyWith(flights: updatedFlights);
      },
    );
  }
}

final flightSearchProvider = StateNotifierProvider<FlightSearchNotifier, FlightSearchState>(
  (ref) => FlightSearchNotifier(
    di.sl<GetFlights>(),
    di.sl<ToggleFavoriteFlight>(),
  ),
);