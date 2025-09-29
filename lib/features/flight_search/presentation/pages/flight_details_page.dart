import 'package:flight_search/core/util/date_formatter.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/flight.dart';

class FlightDetailsPage extends StatelessWidget {
  final Flight flight;

  const FlightDetailsPage({Key? key, required this.flight}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(flight.flightNumber),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              flight.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: flight.isFavorite ? Colors.red : Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.blue[600]!, Colors.blue[700]!],
                ),
              ),
              child: Column(
                children: [
                  // Airline info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            flight.airlineIata ?? flight.airlineName.substring(0, 2),
                            style: TextStyle(
                              color: Colors.blue[600],
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            flight.airlineName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            flight.flightNumber,
                            style: TextStyle(
                              color: Colors.blue[100],
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Route visualization
                  Row(
                    children: [
                      // Departure
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              DateFormatter.formatTime(flight.departureTime),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              flight.departureAirport,
                              style: TextStyle(
                                color: Colors.blue[100],
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      
                      // Flight path
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: Colors.blue[100],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 3,
                                    color: Colors.blue[100],
                                  ),
                                ),
                                Icon(
                                  Icons.flight,
                                  color: Colors.blue[100],
                                  size: 32,
                                ),
                                Expanded(
                                  child: Container(
                                    height: 3,
                                    color: Colors.blue[100],
                                  ),
                                ),
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: Colors.blue[100],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              flight.stops.isEmpty ? 'Direct Flight' : '${flight.stops.length} Stop(s)',
                              style: TextStyle(
                                color: Colors.blue[100],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Arrival
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              DateFormatter.formatTime(flight.arrivalTime),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              flight.arrivalAirport,
                              style: TextStyle(
                                color: Colors.blue[100],
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Details section
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Flight Details',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Details cards
                  _buildDetailCard(
                    'Flight Information',
                    [
                      _DetailItem('Flight Number', flight.flightNumber),
                      _DetailItem('Aircraft', flight.aircraft ?? 'N/A'),
                      _DetailItem('Duration', DateFormatter.formatDuration(flight.duration)),
                      _DetailItem('Status', flight.status.toUpperCase()),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  _buildDetailCard(
                    'Route Information',
                    [
                      _DetailItem('Departure', flight.departureAirport),
                      _DetailItem('Arrival', flight.arrivalAirport),
                      _DetailItem('Stops', flight.stops.isEmpty ? 'Direct' : flight.stops.join(', ')),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  if (flight.price != null)
                    _buildDetailCard(
                      'Pricing',
                      [
                        _DetailItem('Price', '\${flight.price!.toStringAsFixed(2)}'),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(String title, List<_DetailItem> items) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.label,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    item.value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}

class _DetailItem {
  final String label;
  final String value;

  _DetailItem(this.label, this.value);
}