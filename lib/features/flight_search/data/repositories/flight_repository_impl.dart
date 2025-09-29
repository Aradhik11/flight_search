import 'package:dartz/dartz.dart';
import 'package:flight_search/core/error/exceptions.dart';
import 'package:flight_search/core/error/failures.dart';
import '../../domain/entities/flight.dart';
import '../../domain/repositories/flight_repository.dart';
import '../datasources/flight_local_data_source.dart';
import '../datasources/flight_remote_data_source.dart';
import '../models/flight_model.dart';

class FlightRepositoryImpl implements FlightRepository {
  final FlightRemoteDataSource remoteDataSource;
  final FlightLocalDataSource localDataSource;

  FlightRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Flight>>> getFlights({
    required String departure,
    required String arrival,
    required String date,
    int? limit,
    int? offset,
  }) async {
    try {
      final remoteFlights = await remoteDataSource.getFlights(
        departure: departure,
        arrival: arrival,
        date: date,
        limit: limit,
        offset: offset,
      );

      final favoriteFlights = await localDataSource.getFavoriteFlights();
      final favoriteNumbers = favoriteFlights.map((f) => f.flightNumber).toSet();

      final flightsWithFavorites = remoteFlights.map((flight) {
        return flight.copyWith(
          isFavorite: favoriteNumbers.contains(flight.flightNumber),
        );
      }).toList();

      return Right(flightsWithFavorites);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Flight>>> getFavoriteFlights() async {
    try {
      final favoriteFlights = await localDataSource.getFavoriteFlights();
      return Right(favoriteFlights);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> toggleFavoriteFlight(Flight flight) async {
    try {
      await localDataSource.toggleFavoriteFlight(flight as FlightModel);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}