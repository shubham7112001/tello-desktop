// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:devlog/api_helper/api_helper.dart';
import 'package:devlog/globals/global.dart';
import 'package:devlog/networks/network_connectivity.dart';
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_dialog_box/logout_dialog.dart';
import 'package:devlog/utilities/app_dialog_box/simple_dialog.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:devlog/utilities/utils/helper_function.dart';
import 'package:flutter/material.dart';

class LogoutProvider extends ChangeNotifier{
  bool _isProgressBar = false;

  get isProgressBar => _isProgressBar;

  setProgressBarTrue(){
    _isProgressBar = true;
    notifyListeners();
  }

  setProgressBarFalse(){
    _isProgressBar = false;
    notifyListeners();
  }

  onLogOutBtnClick(BuildContext context) async {
    
    if (!await NetworkConnections.checkInternetConnectivity()) {
      HelperFunction.noInternetPopup(context);
    } else {
      final bool apiCallsDataEmpty = await AppGlobals.databaseHelper.isApiCallTableEmpty();

      // IS EMPTY
      if (apiCallsDataEmpty) {
        emptyLogoutPopup(context);
      } else {
        notEmptyLogoutPopup(context);
      }
    }
  }


  logoutSuccessOrNot(BuildContext context) async {
    setProgressBarTrue();
    String result = await ApiHelper.logoutUser();
    debugPrint("Logout Result => $result");
    if (result == MyAppString.success) {
      log("Success called");
      HelperFunction.navigateToLoginPage(context);
      setProgressBarFalse();
      if(result == MyAppString.success) {
        HelperFunction.showSnackBar("Logged Out Successfully", context,c: AppColors.successColor);
      } else {
        HelperFunction.showSnackBar("Login Required", context);
      }
      
    }
    else {
      setProgressBarFalse();
      HelperFunction.showSnackBar(result, context, c: AppColors.errorColor);
      if(Navigator.canPop(context)){
        Navigator.pop(context);

      }
    }
  }

    static emptyLogoutPopup(BuildContext context,
      {String? text, String? subtext, IconData? icon, Color? c}) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => LogoutDialog());
  }

  static notEmptyLogoutPopup(BuildContext context){
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => SimplePopup(
        subText: "Warning!",
        text: "Data not synced properly. Do you\nwant to continue?",
        function: () async {
          Navigator.pop(context);
          emptyLogoutPopup(context);
        },
        isFunction: true,
        color: Colors.yellow,
      )
    );
  }
}