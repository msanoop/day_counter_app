import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/day_counter.dart';

class StorageService {
  static const String _storageKey = 'day_counters';
  static const String _themeKey = 'theme_mode';

  Future<void> saveCounters(List<DayCounter> counters) async {
    final prefs = await SharedPreferences.getInstance();
    final String data = jsonEncode(counters.map((e) => e.toJson()).toList());
    await prefs.setString(_storageKey, data);
  }

  Future<List<DayCounter>> loadCounters() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_storageKey);
    if (data == null) {
      return [];
    }
    try {
      final List<dynamic> jsonList = jsonDecode(data);
      return jsonList.map((e) => DayCounter.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveThemeMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  Future<bool?> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey);
  }
}
