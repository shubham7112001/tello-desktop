import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/screens/AuthScreens/login_screen.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/app_dialog_box/simple_dialog.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';

class HelperFunction{
  static showSnackBar(String text,BuildContext context,{Color? c}){

    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
     SnackBar(
      backgroundColor: c??Colors.red,
          content: Text(text,style: MyAppTextStyles.snackBarTextStyles,),
          duration: const Duration(seconds: 2),
        
          )
          );
  }

  static  noInternetPopup(BuildContext context) {
     showDialog(
      barrierDismissible: false,
        context: context,
        builder: (context) => SimplePopup(
          icon: Icons.signal_wifi_statusbar_connected_no_internet_4_sharp,
          text: "No Internet Connections!\nCheck your connections and try again",
          function: () {
            Navigator.pop(context);
          },
          isFunction: false,
          subText: "Oops",
          useAssets: true,
        )
      );
  }


  static quitPopup(BuildContext context){
    showDialog(
      barrierDismissible: false,
        context: context,
        builder: (context) => SimplePopup(
          color: Colors.yellow,
          icon: Icons.warning,
          text: "Are you sure to quit the application",
          function: () {
            windowManager.destroy();
          },
          isFunction: true,
          subText: "Warning!",
          useAssets: false,
        )
      );
  }



  static navigateToLoginPage(BuildContext context){
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
          return const LoginScreen(dataDetails: MyAppString.success,);
        }));
    });
  }

  static navigateToHomePage(BuildContext context){
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
          return  HomeScreen(isApiCall: false,);
        }));
    });
  }


static showAlertDialog(BuildContext context,String title, String content, VoidCallback function) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        actionsPadding: const  EdgeInsets.only(top: 5, left: 24, right:  24, bottom: 12),
        contentPadding: const EdgeInsets.all(16),
        content:  Text(
          content,
          textAlign: TextAlign.center,
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              ElevatedButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red // Text color
                ),
                onPressed: () {
                  function();
                },
                child: Text(title),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.appMainColor, // Text color
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('No'),
              ),
            ],
          ),
        ],
      );
    },
  );
}

  static String formatWorkingHours(int totalSeconds) {
    const int secondsInMinute = 60;
    const int secondsInHour = 3600;
    const int secondsInDay = 86400;
    const int secondsInWeek = secondsInDay * 7;
    const int secondsInMonth = secondsInDay * 30;
    const int secondsInYear = secondsInDay * 365;

    final Map<String, int> timeUnits = {
      'year': totalSeconds ~/ secondsInYear,
      'month': (totalSeconds % secondsInYear) ~/ secondsInMonth,
      'week': (totalSeconds % secondsInMonth) ~/ secondsInWeek,
      'day': (totalSeconds % secondsInWeek) ~/ secondsInDay,
      'hour': (totalSeconds % secondsInDay) ~/ secondsInHour,
      'minute': (totalSeconds % secondsInHour) ~/ secondsInMinute,
      'second': totalSeconds % secondsInMinute,
    };

    List<String> parts = [];

    bool includeSeconds = totalSeconds < 60;

    timeUnits.forEach((unit, value) {
      if (value > 0 && parts.length < 2) {
        if (unit == 'second' && !includeSeconds) return;
        parts.add("$value $unit${value > 1 ? 's' : ''}");
      }
    });

    if (parts.isEmpty) return "No active";

    return parts.join(", ");
  }





}