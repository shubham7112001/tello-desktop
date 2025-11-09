import 'package:devlog/screens/waiting_screen.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

myAppButton({
  Function()? fun,
  required String text,
  double? height,
  double? width,
  Color? color,
  double? radius,
  bool isLoading = false,
  TextStyle? textStyle,
  double? hPadding = 8.0,
  double? vPadding = 8.0
}){
  return SizedBox(
    width:width??70,
    // height: height ?? 60,
    child: ElevatedButton(
      
        onPressed: fun??(){},
        style: ElevatedButton.styleFrom(
          
          backgroundColor: color ?? AppColors.appMainColor, // Background color
          foregroundColor: Colors.white, // Text color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius??15.0),
          ),
          padding:  EdgeInsets.symmetric(horizontal: hPadding ??  8.0, vertical: vPadding ?? 8.0),
          textStyle: textStyle ??  MyAppTextStyles.buttonTextStyles
        ),
        child: Center(child:   Text(text)),
      ),
  );
}