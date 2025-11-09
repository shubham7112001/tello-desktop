import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class GoFunctions extends StatefulWidget {
  const GoFunctions({super.key});

  @override
  GoFunctionsState createState() => GoFunctionsState();
}

class GoFunctionsState extends State<GoFunctions> {
  static const platform = MethodChannel('goChannel');


  int result = 0;

  Future<void> addNumbers() async {
    try {
      final int sum = await platform.invokeMethod('Add', {"a": 5, "b": 3});
      setState(() {
        result = sum;
      });
    } on PlatformException catch (e) {
      log("Failed to add: '${e.message}'.");
    }
  }

  // add.dart






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter with Go'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: addNumbers,
              child: const Text('Add Numbers'),
            ),
            Text(
              'Result: $result',
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
