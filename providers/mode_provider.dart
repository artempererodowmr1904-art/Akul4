import 'package:flutter/material.dart';

enum WorkMode { normal, shizuku, root }

class ModeProvider extends ChangeNotifier {
  WorkMode currentMode = WorkMode.normal;
  void setMode(WorkMode mode) { currentMode = mode; notifyListeners(); }
  bool isRoot() => currentMode == WorkMode.root;
  bool isShizuku() => currentMode == WorkMode.shizuku || currentMode == WorkMode.root;
}