import 'package:flutter/material.dart';

class CommentProvider extends ChangeNotifier{
   bool _isProgressBar = false;

  get isProgressBar => _isProgressBar;

  updateIsProgressBar(bool val){
    _isProgressBar = val;
    notifyListeners();
  }
  setProgressBarToFalse(){
    _isProgressBar = false;
    notifyListeners();
  }
}