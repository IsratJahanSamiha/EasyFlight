// Displays final booking confirmation and E-ticket info

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/flight_model.dart';
import '../widgets/custom_appbar.dart';

class ETicketPage extends StatelessWidget {
  final Flight flight;
  final String passengerName;
  final String bookingId;

  const ETicketPage({
    super.key,
    required this.flight,
    required this.passengerName,
    required this.bookingId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'E-Ticket', showBack: false),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTicketCard(),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Share.share(
                    'E-Ticket\n'
                        'Passenger: $passengerName\n'
                        'Booking ID: $bookingId\n'
                        'Flight: ${flight.airline} | ${flight.from} → ${flight.to}\n'
                        'Departure: ${flight.departureTime}\n'
                        'Arrival: ${flight.arrivalTime}\n'
                        'Price: ${flight.price}',
                  );
                },
                icon: const Icon(Icons.share, color: Colors.white),
                label: const Text(
                  'Share E-Ticket',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            flight.airline,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('${flight.from} → ${flight.to}'),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Departure: ${flight.departureTime}'),
              Text('Arrival: ${flight.arrivalTime}'),
            ],
          ),
          const SizedBox(height: 8),
          Text('Passenger: $passengerName'),
          const SizedBox(height: 4),
          Text('Booking ID: $bookingId'),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Center(
            child: Column(
              children: [
                const Icon(Icons.qr_code_2, size: 100, color: Colors.blue),
                const SizedBox(height: 8),
                Text(
                  'Scan at boarding gate',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
