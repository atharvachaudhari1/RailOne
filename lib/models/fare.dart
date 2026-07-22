class Fare {
  final String from;
  final String to;
  final int second;
  final int first;
  final int ac;
  final int distance;

  Fare({
    required this.from,
    required this.to,
    required this.second,
    required this.first,
    required this.ac,
    required this.distance,
  });

  factory Fare.fromJson(Map<String, dynamic> json) {
    return Fare(
      from: json['from'] as String,
      to: json['to'] as String,
      second: json['second'] as int,
      first: json['first'] as int,
      ac: json['ac'] as int,
      distance: json['distance'] as int,
    );
  }

  int getFare(String travelClass) {
    switch (travelClass.toLowerCase()) {
      case 'second':
        return second;
      case 'first':
        return first;
      case 'ac':
        return ac;
      default:
        return second;
    }
  }
}
