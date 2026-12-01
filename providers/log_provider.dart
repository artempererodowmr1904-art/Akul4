import 'package:flutter/material.dart';

class LogProvider extends ChangeNotifier {
  final List<String> _logs = [];
  List<String> get logs => _logs;

  void addLog(String message) {
    final timestamp = DateTime.now().toIso8601String().substring(11, 19);
    _logs.add('[$timestamp] $message');
    if (_logs.length > 500) _logs.removeAt(0);
    notifyListeners();
  }
  void clear() { _logs.clear(); notifyListeners(); }
}
