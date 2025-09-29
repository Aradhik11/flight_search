import 'dart:convert';
import 'package:flight_search/core/constants/api_constants.dart';
import 'package:flight_search/core/error/exceptions.dart';
import 'package:http/http.dart' as http;
import '../models/flight_model.dart';

abstract class FlightRemoteDataSource {
  Future<List<FlightModel>> getFlights({
    required String departure,
    required String arrival,
    required String date,
    int? limit,
    int? offset,
  });
}

class FlightRemoteDataSourceImpl implements FlightRemoteDataSource {
  final http.Client client;

  FlightRemoteDataSourceImpl({required this.client});

  @override
  Future<List<FlightModel>> getFlights({
    required String departure,
    required String arrival,
    required String date,
    int? limit,
    int? offset,
  }) async {
    try {
      final queryParams = {
        'access_key': ApiConstants.apiKey,
        'dep_iata': departure,
        'arr_iata': arrival,
        'flight_date': date,
        if (limit != null) 'limit': limit.toString(),
        if (offset != null) 'offset': offset.toString(),
      };

      final uri = Uri.parse(ApiConstants.baseUrl + ApiConstants.flightsEndpoint)
          .replace(queryParameters: queryParams);

      final response = await client.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        
        if (jsonResponse['success'] == false) {
          throw ServerException(jsonResponse['error']?['message'] ?? 'API Error');
        }

        final List<dynamic> flightsList = jsonResponse['data'] ?? [];
        return flightsList
            .map((flight) => FlightModel.fromJson(flight))
            .toList();
      } else {
        throw ServerException('Failed to fetch flights: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Network error: ${e.toString()}');
    }
  }
}