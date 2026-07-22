import 'package:intl/intl.dart';

class AppHelper {
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatTime(DateTime time) {
    return DateFormat('hh:mm a').format(time);
  }

  static String formatTime24(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  static String formatDuration(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  static int calculateTotalPassengers(int adults, int children, int seniorCitizens) {
    return adults + children + seniorCitizens;
  }

  static String getTravelClassLabel(String travelClass) {
    switch (travelClass.toLowerCase()) {
      case 'second':
        return 'Second Class';
      case 'first':
        return 'First Class';
      case 'ac':
        return 'AC';
      default:
        return travelClass;
    }
  }
}
