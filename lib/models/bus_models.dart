class BusTrip {
  final String id;
  final String routeCode;
  final String routeTitle;
  final String serviceType; // 'Highway Express' or 'Normal Route'
  final String category; // 'A/C', 'Semi-Luxury', 'Normal'
  final String badgeLabel;
  final String busNumber;
  final int fareLkr;
  final String startCity;
  final String startTime;
  final String pickupHalt;
  final String pickupTime;
  final String dropoffCity;
  final String dropoffHalt;
  final String dropoffTime;
  final String estTravelDuration;
  final int seatsLeft;
  final double rating;
  final List<String> bookedSeats;

  const BusTrip({
    required this.id,
    required this.routeCode,
    required this.routeTitle,
    required this.serviceType,
    required this.category,
    required this.badgeLabel,
    required this.busNumber,
    required this.fareLkr,
    required this.startCity,
    required this.startTime,
    required this.pickupHalt,
    required this.pickupTime,
    required this.dropoffCity,
    required this.dropoffHalt,
    required this.dropoffTime,
    required this.estTravelDuration,
    required this.seatsLeft,
    required this.rating,
    required this.bookedSeats,
  });
}

class BookingRecord {
  final String bookingId;
  final BusTrip trip;
  final String travelDate;
  final List<String> seats;
  final int bookingFeeLkr;
  final int totalPaidLkr;
  final String paymentMethod;
  final String passengerName;

  const BookingRecord({
    required this.bookingId,
    required this.trip,
    required this.travelDate,
    required this.seats,
    required this.bookingFeeLkr,
    required this.totalPaidLkr,
    required this.paymentMethod,
    required this.passengerName,
  });
}

class MockData {
  static const List<BusTrip> trips = [
    BusTrip(
      id: 'trip_01',
      routeCode: 'Route 01',
      routeTitle: 'Colombo - Kandy',
      serviceType: 'Normal Route',
      category: 'A/C',
      badgeLabel: 'A/C Luxury',
      busNumber: 'ND-4582',
      fareLkr: 1150,
      startCity: 'Colombo',
      startTime: '07:00 AM',
      pickupHalt: 'Kadawatha',
      pickupTime: '07:35 AM',
      dropoffCity: 'Kandy',
      dropoffHalt: 'Goods Shed Bus Stand, Kandy',
      dropoffTime: '10:20 AM',
      estTravelDuration: '2h 45m',
      seatsLeft: 14,
      rating: 4.8,
      bookedSeats: ['B3', 'D2', 'E3', 'E4', 'G1', 'G2', 'H4'],
    ),
    BusTrip(
      id: 'trip_02',
      routeCode: 'Route 02',
      routeTitle: 'Colombo - Kandy',
      serviceType: 'Normal Route',
      category: 'Semi-Luxury',
      badgeLabel: 'Semi-Luxury',
      busNumber: 'NC-7714',
      fareLkr: 680,
      startCity: 'Colombo',
      startTime: '07:30 AM',
      pickupHalt: 'Kadawatha',
      pickupTime: '08:05 AM',
      dropoffCity: 'Kandy',
      dropoffHalt: 'Goods Shed Bus Stand, Kandy',
      dropoffTime: '10:40 AM',
      estTravelDuration: '3h 10m',
      seatsLeft: 8,
      rating: 4.6,
      bookedSeats: ['A1', 'A2', 'B1', 'C3', 'D1', 'F2', 'G4'],
    ),
    BusTrip(
      id: 'trip_03',
      routeCode: 'Route 01',
      routeTitle: 'Colombo - Kandy',
      serviceType: 'Normal Route',
      category: 'Normal',
      badgeLabel: 'Normal',
      busNumber: 'NB-3190',
      fareLkr: 420,
      startCity: 'Colombo',
      startTime: '08:00 AM',
      pickupHalt: 'Kadawatha',
      pickupTime: '08:40 AM',
      dropoffCity: 'Kandy',
      dropoffHalt: 'Goods Shed Bus Stand, Kandy',
      dropoffTime: '12:15 PM',
      estTravelDuration: '3h 35m',
      seatsLeft: 19,
      rating: 4.3,
      bookedSeats: ['A3', 'B2', 'D4', 'E1'],
    ),
    BusTrip(
      id: 'trip_04',
      routeCode: 'EX-01',
      routeTitle: 'Kadawatha - Galle (Highway)',
      serviceType: 'Highway Express',
      category: 'A/C',
      badgeLabel: 'Highway A/C',
      busNumber: 'ND-9021',
      fareLkr: 1450,
      startCity: 'Kadawatha',
      startTime: '08:15 AM',
      pickupHalt: 'Kadawatha Interchange',
      pickupTime: '08:15 AM',
      dropoffCity: 'Galle',
      dropoffHalt: 'Galle Central Bus Stand',
      dropoffTime: '10:05 AM',
      estTravelDuration: '1h 50m',
      seatsLeft: 11,
      rating: 4.9,
      bookedSeats: ['A1', 'B2', 'C4', 'F1', 'F2'],
    ),
  ];

  static const List<Map<String, String>> suggestedStops = [
    {'title': 'Colombo Fort', 'distance': '18 km', 'halt': 'Colombo Fort Central Bus Stand'},
    {'title': 'Peradeniya Junction', 'distance': '105 km', 'halt': 'Peradeniya Main Bus Halt'},
    {'title': 'Makumbura Multimodal Center', 'distance': '26 km', 'halt': 'Makumbura Highway Hub'},
  ];
}
