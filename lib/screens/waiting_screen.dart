import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class WaitingScreen extends StatefulWidget {
  const WaitingScreen({super.key});

  

  @override
  WaitingScreenState createState() => WaitingScreenState();
}

class WaitingScreenState extends State<WaitingScreen> {
  List<String> loadingTexts = [
    "Loading!",
    "Please wait!",
    "Hold On!"
  ];
  int _currentTextIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startLoadingTextAnimation();
  }

  void _startLoadingTextAnimation() {
    // Future.delayed(const Duration(seconds: 3),(){

      _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
        setState(() {
          _currentTextIndex = (_currentTextIndex + 1) % loadingTexts.length;
        });
      });

    // });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const CircularProgressIndicator(
          color: Colors.white,
          
        ),
        const SizedBox(height: 20),
        Text(loadingTexts[_currentTextIndex],style: MyAppTextStyles.appBarTextStyles,),
      ],
    );
  }
}
