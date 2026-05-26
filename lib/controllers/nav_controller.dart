import 'package:flutter/material.dart';

class NavController extends ChangeNotifier {
  int index = 0;

  void changeTab(int newIndex) {
    index = newIndex;
    notifyListeners();
  }
}