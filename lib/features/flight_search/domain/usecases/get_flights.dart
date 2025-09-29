import 'package:dartz/dartz.dart';
import 'package:flight_search/core/error/failures.dart';
import 'package:flight_search/core/usecases/usecases.dart';
import '../entities/flight.dart';
import '../repositories/flight_repository.dart';

class GetFlights implements UseCase<List<Flight>, FlightSearchParams> {
  final FlightRepository repository;

  GetFlights(this.repository);

  @override
  Future<Either<Failure, List<Flight>>> call(FlightSearchParams params) async {
    return await repository.getFlights(
      departure: params.departure,
      arrival: params.arrival,
      date: params.date,
      limit: params.limit,
      offset: params.offset,
    );
  }
}

class FlightSearchParams {
  final String departure;
  final String arrival;
  final String date;
  final int? limit;
  final int? offset;

  const FlightSearchParams({
    required this.departure,
    required this.arrival,
    required this.date,
    this.limit,
    this.offset,
  });
}