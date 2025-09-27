import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }
  
  static String formatTime(String timeString) {
    try {
      final time = DateTime.parse(timeString);
      return DateFormat('HH:mm').format(time);
    } catch (e) {
      return timeString;
    }
  }
  
  static String formatDuration(String? duration) {
    if (duration == null) return 'N/A';
    return duration;
  }
}
```

## 2. Domain Layer

### domain/entities/flight.dart
```dart
import 'package:equatable/equatable.dart';

class Flight extends Equatable {
  final String flightNumber;
  final String airlineName;
  final String? airlineIata;
  final String departureAirport;
  final String arrivalAirport;
  final String departureTime;
  final String arrivalTime;
  final String? duration;
  final String? aircraft;
  final List<String> stops;
  final double? price;
  final String status;
  final bool isFavorite;

  const Flight({
    required this.flightNumber,
    required this.airlineName,
    this.airlineIata,
    required this.departureAirport,
    required this.arrivalAirport,
    required this.departureTime,
    required this.arrivalTime,
    this.duration,
    this.aircraft,
    this.stops = const [],
    this.price,
    required this.status,
    this.isFavorite = false,
  });

  Flight copyWith({
    bool? isFavorite,
  }) {
    return Flight(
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
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        flightNumber,
        airlineName,
        airlineIata,
        departureAirport,
        arrivalAirport,
        departureTime,
        arrivalTime,
        duration,
        aircraft,
        stops,
        price,
        status,
        isFavorite,
      ];
}