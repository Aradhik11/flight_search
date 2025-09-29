import 'package:dartz/dartz.dart';
import 'package:flight_search/core/error/failures.dart';
import 'package:flight_search/core/usecases/usecases.dart';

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
