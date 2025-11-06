// Flight data model + mock data for EasyFlight app

class Flight {
  final String id;
  final String airline;
  final String from;
  final String to;
  final String departureTime;
  final String arrivalTime;
  final String price;
  final String duration;
  final String baggage;
  final String refundPolicy;

  Flight({
    required this.id,
    required this.airline,
    required this.from,
    required this.to,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.duration,
    required this.baggage,
    required this.refundPolicy,
  });
}

// Static mock data
final List<Flight> mockFlights = [
  Flight(
    id: 'FL001',
    airline: 'Air Asia',
    from: 'Dhaka (DAC)',
    to: 'Riyadh (RUH)',
    departureTime: '08:30 AM',
    arrivalTime: '12:10 PM',
    price: '\$350',
    duration: '5h 40m',
    baggage: '7kg Cabin + 20kg Check-in',
    refundPolicy: 'Refundable within 24 hours',
  ),
  Flight(
    id: 'FL002',
    airline: 'Qatar Airways',
    from: 'Dhaka (DAC)',
    to: 'Jeddah (JED)',
    departureTime: '10:00 AM',
    arrivalTime: '01:45 PM',
    price: '\$420',
    duration: '5h 45m',
    baggage: '7kg Cabin + 23kg Check-in',
    refundPolicy: 'Partially refundable',
  ),
  Flight(
    id: 'FL003',
    airline: 'Emirates',
    from: 'Dhaka (DAC)',
    to: 'Dubai (DXB)',
    departureTime: '09:15 AM',
    arrivalTime: '11:50 AM',
    price: '\$300',
    duration: '4h 35m',
    baggage: '10kg Cabin + 25kg Check-in',
    refundPolicy: 'Non-refundable',
  ),
];
