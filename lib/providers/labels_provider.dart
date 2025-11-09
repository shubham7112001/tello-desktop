import 'package:flutter/material.dart';

class LabelDisplayProvider extends ChangeNotifier {
  List<String>? allLabels;
  List<String> visibleLabels = [];
  List<String> hiddenLabels = [];

  LabelDisplayProvider({List<String>? allLabels}){
    this.allLabels = allLabels ?? [] ;
  }

  void calculateVisibleLabels(double availableWidth) {
    double usedWidth = 0;
    List<String> tempVisible = [];
    List<String> tempHidden = [];

    for (var label in allLabels!) {
      final textPainter = TextPainter(
        text: TextSpan(text: label, style: TextStyle(fontSize: 14)),
        maxLines: 1,
        textDirection: TextDirection.ltr,
      )..layout();

      double labelWidth = textPainter.size.width + 3;

      if (usedWidth + labelWidth < availableWidth - 30) {
        usedWidth += labelWidth;
        tempVisible.add(label);
      } else {
        tempHidden.add(label);
      }
    }

    visibleLabels = tempVisible;
    hiddenLabels = tempHidden;
    notifyListeners();
  }
}
