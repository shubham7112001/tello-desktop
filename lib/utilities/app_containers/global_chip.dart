import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

Widget chip(String text, {Color? bgColor, TextStyle? style}){
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    decoration:  BoxDecoration(
      border: Border.all(
        color: bgColor ?? AppColors.appMainColor,  // Border color
        width: 1.0,          // Border width
      ),
      borderRadius: const BorderRadius.all(Radius.circular(4)),
      color: bgColor
    ),
    child: Text(text, style: style ?? MyAppTextStyles.appMainTextStyles10black,));
}