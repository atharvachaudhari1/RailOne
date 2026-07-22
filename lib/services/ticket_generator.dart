import '../models/ticket.dart';

class TicketGenerator {
  Ticket generate({
    required String sourceStation,
    required String destinationStation,
    required String journeyType,
    required String travelClass,
    required int adults,
    required int children,
    required int seniorCitizens,
    required int fare,
    required int distance,
  }) {
    final now = DateTime.now();
    final expiry = now.add(const Duration(hours: 2));

    return Ticket(
      ticketNumber: Ticket.generateTicketNumber(),
      journeyId: Ticket.generateJourneyId(),
      sourceStation: sourceStation,
      destinationStation: destinationStation,
      journeyType: journeyType,
      travelClass: travelClass,
      adults: adults,
      children: children,
      seniorCitizens: seniorCitizens,
      fare: fare,
      distance: distance,
      bookingDate: now,
      bookingTime: now,
      ticketExpiry: expiry,
      passengerId: Ticket.generatePassengerId(),
    );
  }
}
