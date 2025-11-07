// Displays list of flights based on user's search inputs

import 'package:flutter/material.dart';
import '../models/flight_model.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/flight_card.dart';
import 'flight_details_page.dart';

class SearchFlightsPage extends StatelessWidget {
  final String from;
  final String to;
  final DateTime? date;
  final int passengers;
  final String travelClass;

  const SearchFlightsPage({
    super.key,
    required this.from,
    required this.to,
    required this.date,
    required this.passengers,
    required this.travelClass,
  });

  @override
  Widget build(BuildContext context) {
    // Filter mock flights (simple filter by destination)
    final results = mockFlights
        .where((f) => f.from.contains(from.split('(').first.trim()) || f.to.contains(to.split('(').first.trim()))
        .toList();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Available Flights'),
      body: results.isEmpty
          ? const Center(child: Text('No flights found'))
          : ListView.builder(
        itemCount: results.length,
        itemBuilder: (context, index) {
          final flight = results[index];
          return FlightCard(
            flight: flight,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FlightDetailsPage(flight: flight),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
