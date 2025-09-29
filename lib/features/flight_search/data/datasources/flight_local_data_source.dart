import 'dart:convert';
import 'package:flight_search/core/error/exceptions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/flight_model.dart';

abstract class FlightLocalDataSource {
  Future<List<FlightModel>> getFavoriteFlights();
  Future<void> cacheFavoriteFlights(List<FlightModel> flights);
  Future<void> toggleFavoriteFlight(FlightModel flight);
}

class FlightLocalDataSourceImpl implements FlightLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String favoritesKey = 'favorite_flights';

  FlightLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<FlightModel>> getFavoriteFlights() async {
    try {
      final jsonString = sharedPreferences.getString(favoritesKey);
      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        return jsonList.map((json) => FlightModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      throw CacheException('Failed to get favorite flights');
    }
  }

  @override
  Future<void> cacheFavoriteFlights(List<FlightModel> flights) async {
    try {
      final jsonList = flights.map((flight) => flight.toJson()).toList();
      await sharedPreferences.setString(favoritesKey, json.encode(jsonList));
    } catch (e) {
      throw CacheException('Failed to cache favorite flights');
    }
  }

  @override
  Future<void> toggleFavoriteFlight(FlightModel flight) async {
    try {
      final favoriteFlights = await getFavoriteFlights();
      final existingIndex = favoriteFlights.indexWhere(
        (f) => f.flightNumber == flight.flightNumber,
      );

      if (existingIndex != -1) {
        favoriteFlights.removeAt(existingIndex);
      } else {
        favoriteFlights.add(flight.copyWith(isFavorite: true) as FlightModel);
      }

      await cacheFavoriteFlights(favoriteFlights);
    } catch (e) {
      throw CacheException('Failed to toggle favorite flight');
    }
  }
}