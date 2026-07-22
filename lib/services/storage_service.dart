import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ticket.dart';
import '../utils/constants.dart';

class StorageService {
  static const String _historyKey = AppConstants.historyKey;
  static const String _themeKey = AppConstants.themeKey;
  static const String _timeFormatKey = AppConstants.timeFormatKey;
  static const String _autoSaveKey = AppConstants.autoSaveKey;

  Future<void> saveTicket(Ticket ticket) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getHistory();
    history.insert(0, ticket);
    if (history.length > AppConstants.maxHistoryCount) {
      history.removeRange(AppConstants.maxHistoryCount, history.length);
    }
    final jsonList = history.map((t) => t.toJson()).toList();
    await prefs.setString(_historyKey, json.encode(jsonList));
  }

  Future<List<Ticket>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_historyKey);
    if (jsonString == null) return [];
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => Ticket.fromJson(json)).toList();
  }

  Future<void> deleteTicket(String ticketNumber) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getHistory();
    history.removeWhere((t) => t.ticketNumber == ticketNumber);
    final jsonList = history.map((t) => t.toJson()).toList();
    await prefs.setString(_historyKey, json.encode(jsonList));
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }

  Future<void> saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  Future<bool> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }

  Future<void> saveTimeFormat(bool is24Hour) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_timeFormatKey, is24Hour);
  }

  Future<bool> getTimeFormat() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_timeFormatKey) ?? false;
  }

  Future<void> saveAutoSave(bool autoSave) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_autoSaveKey, autoSave);
  }

  Future<bool> getAutoSave() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_autoSaveKey) ?? true;
  }
}
