import 'package:flutter/foundation.dart';
import '../models/day_counter.dart';
import '../services/storage_service.dart';

class CounterProvider extends ChangeNotifier {
  final StorageService _storageService;
  List<DayCounter> _counters = [];
  bool _isLoading = false;

  CounterProvider(this._storageService) {
    _loadCounters();
  }

  List<DayCounter> get counters => _counters;
  bool get isLoading => _isLoading;

  Future<void> _loadCounters() async {
    _isLoading = true;
    notifyListeners();
    _counters = await _storageService.loadCounters();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCounter(String title) async {
    final newCounter = DayCounter(title: title, createdAt: DateTime.now());
    _counters.add(newCounter);
    await _storageService.saveCounters(_counters);
    notifyListeners();
  }

  Future<void> deleteCounter(String id) async {
    _counters.removeWhere((element) => element.id == id);
    await _storageService.saveCounters(_counters);
    notifyListeners();
  }

  // Note: Increment/Reset in this multi-counter context might mean:
  // 1. Resetting the "start date" to today.
  // 2. We don't "increment" days manually, they are calculated from date.
  // BUT the user asked for "increment button" in original app.
  // If we stick to "Days since...", incrementing day count means shifting the start date one day BACK.
  // Reset means setting start date to NOW.

  Future<void> resetCounter(String id) async {
    final index = _counters.indexWhere((c) => c.id == id);
    if (index != -1) {
      _counters[index].createdAt = DateTime.now();
      await _storageService.saveCounters(_counters);
      notifyListeners();
    }
  }

  // To support "adding a day" (increment count), we move the created date one day back.
  Future<void> incrementCounter(String id) async {
    final index = _counters.indexWhere((c) => c.id == id);
    if (index != -1) {
      _counters[index].createdAt = _counters[index].createdAt.subtract(
        const Duration(days: 1),
      );
      await _storageService.saveCounters(_counters);
      notifyListeners();
    }
  }
}
