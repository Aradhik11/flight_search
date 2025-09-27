import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../entities/flight.dart';
import '../repositories/flight_repository.dart';

class ToggleFavoriteFlight implements UseCase<void, Flight> {
  final FlightRepository repository;

  ToggleFavoriteFlight(this.repository);

  @override
  Future<Either<Failure, void>> call(Flight flight) async {
    return await repository.toggleFavoriteFlight(flight);
  }
}
```

## 3. Data Layer

### data/models/flight_model.dart
```dart
import '../../../domain/entities/flight.dart';

class FlightModel extends Flight {
  const FlightModel({
    required String flightNumber,
    required String airlineName,
    String? airlineIata,
    required String departureAirport,
    required String arrivalAirport,
    required String departureTime,
    required String arrivalTime,
    String? duration,
    String? aircraft,
    List<String> stops = const [],
    double? price,
    required String status,
    bool isFavorite = false,
  }) : super(
          flightNumber: flightNumber,
          airlineName: airlineName,
          airlineIata: airlineIata,
          departureAirport: departureAirport,
          arrivalAirport: arrivalAirport,
          departureTime: departureTime,
          arrivalTime: arrivalTime,
          duration: duration,
          aircraft: aircraft,
          stops: stops,
          price: price,
          status: status,
          isFavorite: isFavorite,
        );

  factory FlightModel.fromJson(Map<String, dynamic> json) {
    return FlightModel(
      flightNumber: json['flight']?['iata'] ?? 'N/A',
      airlineName: json['airline']?['name'] ?? 'Unknown Airline',
      airlineIata: json['airline']?['iata'],
      departureAirport: json['departure']?['airport'] ?? 'Unknown',
      arrivalAirport: json['arrival']?['airport'] ?? 'Unknown',
      departureTime: json['departure']?['scheduled'] ?? '',
      arrivalTime: json['arrival']?['scheduled'] ?? '',
      duration: json['flight']?['duration']?.toString(),
      aircraft: json['aircraft']?['registration'],
      status: json['flight_status'] ?? 'unknown',
      price: _generateRandomPrice(), // Since API doesn't provide prices
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flightNumber': flightNumber,
      'airlineName': airlineName,
      'airlineIata': airlineIata,
      'departureAirport': departureAirport,
      'arrivalAirport': arrivalAirport,
      'departureTime': departureTime,
      'arrivalTime': arrivalTime,
      'duration': duration,
      'aircraft': aircraft,
      'stops': stops,
      'price': price,
      'status': status,
      'isFavorite': isFavorite,
    };
  }

  static double _generateRandomPrice() {
    return 100 + (DateTime.now().millisecondsSinceEpoch % 900).toDouble();
  }
}