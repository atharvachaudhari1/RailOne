import 'package:uuid/uuid.dart';

class Ticket {
  final String ticketNumber;
  final String journeyId;
  final String sourceStation;
  final String destinationStation;
  final String journeyType;
  final String travelClass;
  final int adults;
  final int children;
  final int seniorCitizens;
  final int fare;
  final int distance;
  final DateTime bookingDate;
  final DateTime bookingTime;
  final DateTime ticketExpiry;
  final String passengerId;

  Ticket({
    required this.ticketNumber,
    required this.journeyId,
    required this.sourceStation,
    required this.destinationStation,
    required this.journeyType,
    required this.travelClass,
    required this.adults,
    required this.children,
    required this.seniorCitizens,
    required this.fare,
    required this.distance,
    required this.bookingDate,
    required this.bookingTime,
    required this.ticketExpiry,
    required this.passengerId,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      ticketNumber: json['ticketNumber'] as String,
      journeyId: json['journeyId'] as String,
      sourceStation: json['sourceStation'] as String,
      destinationStation: json['destinationStation'] as String,
      journeyType: json['journeyType'] as String,
      travelClass: json['travelClass'] as String,
      adults: json['adults'] as int,
      children: json['children'] as int,
      seniorCitizens: json['seniorCitizens'] as int,
      fare: json['fare'] as int,
      distance: json['distance'] as int,
      bookingDate: DateTime.parse(json['bookingDate'] as String),
      bookingTime: DateTime.parse(json['bookingTime'] as String),
      ticketExpiry: DateTime.parse(json['ticketExpiry'] as String),
      passengerId: json['passengerId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ticketNumber': ticketNumber,
      'journeyId': journeyId,
      'sourceStation': sourceStation,
      'destinationStation': destinationStation,
      'journeyType': journeyType,
      'travelClass': travelClass,
      'adults': adults,
      'children': children,
      'seniorCitizens': seniorCitizens,
      'fare': fare,
      'distance': distance,
      'bookingDate': bookingDate.toIso8601String(),
      'bookingTime': bookingTime.toIso8601String(),
      'ticketExpiry': ticketExpiry.toIso8601String(),
      'passengerId': passengerId,
    };
  }

  static String generateTicketNumber() {
    final year = DateTime.now().year;
    final random = (100000 + DateTime.now().millisecondsSinceEpoch % 900000);
    return 'DEMO-$year-$random';
  }

  static String generateJourneyId() {
    final random = (100000 + DateTime.now().millisecondsSinceEpoch % 900000);
    return 'SIM-$random';
  }

  static String generatePassengerId() {
    return const Uuid().v4();
  }
}
