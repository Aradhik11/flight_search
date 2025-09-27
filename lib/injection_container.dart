import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'features/flight_search/data/datasources/flight_local_data_source.dart';
import 'features/flight_search/data/datasources/flight_remote_data_source.dart';
import 'features/flight_search/data/repositories/flight_repository_impl.dart';
import 'features/flight_search/domain/repositories/flight_repository.dart';
import 'features/flight_search/domain/usecases/get_flights.dart';
import 'features/flight_search/domain/usecases/toggle_favorite_flight.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Flight Search
  // Use cases
  sl.registerLazySingleton(() => GetFlights(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteFlight(sl()));

  // Repository
  sl.registerLazySingleton<FlightRepository>(
    () => FlightRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<FlightRemoteDataSource>(
    () => FlightRemoteDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<FlightLocalDataSource>(
    () => FlightLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
}