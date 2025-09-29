import 'package:dartz/dartz.dart';
import 'package:flight_search/core/error/failures.dart';
import '../entities/flight.dart';

abstract class FlightRepository {
  Future<Either<Failure, List<Flight>>> getFlights({
    required String departure,
    required String arrival,
    required String date,
    int? limit,
    int? offset,
  });
  
  Future<Either<Failure, List<Flight>>> getFavoriteFlights();
  Future<Either<Failure, void>> toggleFavoriteFlight(Flight flight);
}