import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/flight_providers.dart';

class SearchForm extends ConsumerWidget {
  const SearchForm({Key? key}) : super(key: key);

  static const List<Map<String, String>> airports = [
    {'code': 'JFK', 'name': 'New York - John F. Kennedy'},
    {'code': 'LAX', 'name': 'Los Angeles - LAX'},
    {'code': 'LHR', 'name': 'London - Heathrow'},
    {'code': 'CDG', 'name': 'Paris - Charles de Gaulle'},
    {'code': 'FRA', 'name': 'Frankfurt - Main'},
    {'code': 'NRT', 'name': 'Tokyo - Narita'},
    {'code': 'DXB', 'name': 'Dubai - International'},
    {'code': 'SIN', 'name': 'Singapore - Changi'},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(searchFormProvider);
    final formNotifier = ref.read(searchFormProvider.notifier);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // From dropdown
            _buildDropdownField(
              context: context,
              label: 'From',
              value: formState.departure,
              onChanged: formNotifier.updateDeparture,
              icon: Icons.flight_takeoff,
            ),
            const SizedBox(height: 16),
            
            // Swap button
            Row(
              children: [
                const Expanded(child: Divider()),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {
                      final temp = formState.departure;
                      formNotifier.updateDeparture(formState.arrival);
                      formNotifier.updateArrival(temp);
                    },
                    icon: Icon(Icons.swap_vert, color: Colors.blue[600]),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: 16),
            
            // To dropdown
            _buildDropdownField(
              context: context,
              label: 'To',
              value: formState.arrival,
              onChanged: formNotifier.updateArrival,
              icon: Icons.flight_land,
            ),
            const SizedBox(height: 24),
            
            // Date picker
            InkWell(
              onTap: () => _selectDate(context, formNotifier, formState.selectedDate),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, color: Colors.blue[600]),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Departure Date',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${formState.selectedDate.day}/${formState.selectedDate.month}/${formState.selectedDate.year}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required BuildContext context,
    required String label,
    required String value,
    required Function(String) onChanged,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Row(
            children: [
              Icon(icon, color: Colors.blue[600]),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const Text(
                    'Select airport',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
          value: value.isEmpty ? null : value,
          onChanged: (String? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
          items: airports.map<DropdownMenuItem<String>>((airport) {
            return DropdownMenuItem<String>(
              value: airport['code'],
              child: Row(
                children: [
                  Icon(icon, color: Colors.blue[600]),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        airport['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    SearchFormNotifier notifier,
    DateTime currentDate,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.light,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != currentDate) {
      notifier.updateDate(picked);
    }
  }
}