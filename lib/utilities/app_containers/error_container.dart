import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

SizedBox errorContainer({
  required String errorText
}){
  return SizedBox(
    height: 30,
    child: Text(errorText,style: MyAppTextStyles.errorTextStyles,),
  );
}