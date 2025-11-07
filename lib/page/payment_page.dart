// Displays payment summary and payment method options

import 'package:flutter/material.dart';
import '../page/e_ticket_page.dart';
import '../models/flight_model.dart';
import '../widgets/custom_appbar.dart';

class PaymentPage extends StatefulWidget {
  final Flight flight;
  final String name;
  final String email;
  final String passport;

  const PaymentPage({
    super.key,
    required this.flight,
    required this.name,
    required this.email,
    required this.passport,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _selectedMethod = 'Credit Card';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Payment Confirmation'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFlightSummary(),
            const SizedBox(height: 20),
            const Text(
              'Select Payment Method',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            _buildPaymentOption('Credit Card'),
            _buildPaymentOption('Mobile Banking'),
            _buildPaymentOption('Cash on Airport'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ETicketPage(
                        flight: widget.flight,
                        passengerName: widget.name,
                        bookingId: 'EZY${DateTime.now().millisecondsSinceEpoch % 10000}',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Pay Now',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlightSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${widget.flight.from} → ${widget.flight.to}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Text('Airline: ${widget.flight.airline}'),
          const SizedBox(height: 10),
          const Divider(),
          const Text('Price Breakdown:',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
            Text('Base Fare'),
            Text('\$100'),
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
            Text('Taxes'),
            Text('\$20'),
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
            Text('Discount'),
            Text('-\$10'),
          ]),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(widget.flight.price,
                  style: const TextStyle(
                      color: Colors.blue, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String method) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Radio<String>(
        value: method,
        groupValue: _selectedMethod,
        onChanged: (val) {
          setState(() => _selectedMethod = val!);
        },
      ),
      title: Text(method),
    );
  }
}
