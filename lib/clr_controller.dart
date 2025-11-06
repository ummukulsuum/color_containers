import 'package:flutter/material.dart';

class ColorController extends ChangeNotifier{
  Color selectedColor=Colors.white;

  void changeColor(Color color){
    selectedColor=color;
    notifyListeners();
  }

}