
import 'package:flutter/material.dart';

class NavProvider with ChangeNotifier {
  // set the initail index
  int _selectedIndex = 0;

  //get current index from selected
  int get currentIndex => _selectedIndex;

  //set index function

  void setIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
