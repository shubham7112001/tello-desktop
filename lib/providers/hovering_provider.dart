import 'package:flutter/material.dart';

class HoveringProvider extends ChangeNotifier{
  bool _isHovering = false;

  get isHovering => _isHovering;

  void setHovering(bool value) {
    if (_isHovering != value) {
      _isHovering = value;
      notifyListeners();
    }
  }
}