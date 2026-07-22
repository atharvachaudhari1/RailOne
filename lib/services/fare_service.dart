import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/fare.dart';

class FareService {
  List<Fare> _fares = [];
  bool _loaded = false;

  Future<void> loadFares() async {
    if (_loaded) return;
    final jsonString = await rootBundle.loadString('lib/database/fares.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    _fares = jsonList.map((json) => Fare.fromJson(json)).toList();
    _loaded = true;
  }

  Fare? findFare(String from, String to) {
    for (var fare in _fares) {
      if (fare.from == from && fare.to == to) {
        return fare;
      }
    }
    return null;
  }

  int calculateFare(String from, String to, String travelClass) {
    final fare = findFare(from, to);
    if (fare != null) {
      return fare.getFare(travelClass);
    }
    return 0;
  }

  int getDistance(String from, String to) {
    final fare = findFare(from, to);
    if (fare != null) {
      return fare.distance;
    }
    return 0;
  }

  List<Fare> get allFares => _fares;
}
