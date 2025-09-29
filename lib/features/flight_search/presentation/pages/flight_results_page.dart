import 'package:flight_search/features/flight_search/presentation/pages/flight_details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/flight_providers.dart';
import '../widgets/flight_card.dart';
import '../widgets/loading_widget.dart';

class FlightResultsPage extends ConsumerWidget {
  const FlightResultsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchState = ref.watch(flightSearchProvider);
    final formState = ref.watch(searchFormProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flight Results'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search summary
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.blue[600]!, Colors.blue[700]!],
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formState.departure,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Departure',
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.flight_takeoff,
                      color: Colors.blue[100],
                      size: 24,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          formState.arrival,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Arrival',
                          style: TextStyle(
                            color: Colors.blue[100],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '${formState.selectedDate.day}/${formState.selectedDate.month}/${formState.selectedDate.year}',
                  style: TextStyle(
                    color: Colors.blue[100],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          
          // Results content
          Expanded(
            child: _buildContent(searchState, ref),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(FlightSearchState searchState, WidgetRef ref) {
    switch (searchState.status) {
      case FlightSearchStatus.loading:
        return const LoadingWidget();
      
      case FlightSearchStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'Oops! Something went wrong',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  searchState.errorMessage ?? 'Please try again later',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.of(ref.context).pop(),
                  child: const Text('Back to Search'),
                ),
              ],
            ),
          ),
        );
      
      case FlightSearchStatus.success:
        if (searchState.flights.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.flight_outlined,
                    size: 64,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No flights found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Try adjusting your search criteria',
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: searchState.flights.length,
          itemBuilder: (context, index) {
            final flight = searchState.flights[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FlightCard(
                flight: flight,
                onTap: () => _navigateToDetails(ref.context, flight),
                onFavoriteToggle: () => ref
                    .read(flightSearchProvider.notifier)
                    .toggleFavorite(flight),
              ),
            );
          },
        );
      
      default:
        return const Center(child: Text('Start searching for flights'));
    }
  }

  void _navigateToDetails(BuildContext context, flight) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FlightDetailsPage(flight: flight),
      ),
    );
  }
}