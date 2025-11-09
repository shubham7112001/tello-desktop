import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyAppTextStyles{
  final abc = GoogleFonts();
  static final  appMainTextStyles24 = GoogleFonts.roboto(fontSize: 24,color: AppColors.appTextColor);
  static final  appMainTextStylesbold24 = GoogleFonts.roboto(fontSize: 24,color: AppColors.appTextColor,fontWeight: FontWeight.bold);
  static final  appMainTextStyles20 = GoogleFonts.roboto(fontSize: 20,color: AppColors.appTextColor);
  static final  appMainTextStyles14 = GoogleFonts.roboto(fontSize: 14,color: AppColors.appTextColor);
  static final  appMainTextStyles12 = GoogleFonts.roboto(fontSize: 12,color: AppColors.appTextColor);
  static final  appMainTextStyles10black = GoogleFonts.roboto(fontSize: 10,color: AppColors.appTextColor);
  static final  appMainTextStyles10white = GoogleFonts.roboto(fontSize: 10,color: Colors.white);
  static final  appMainTextStyles10whitebold = GoogleFonts.roboto(fontSize: 10,color:Colors.white,fontWeight: FontWeight.bold);
  static final  appBarTextStyles = GoogleFonts.roboto(fontSize: 18,color:Colors.white,fontWeight: FontWeight.bold);
  static final  textFieldTextStyles =  GoogleFonts.roboto(fontSize: 14,color: AppColors.appTextColor);
  static final  textFieldWhiteTextStyles =  GoogleFonts.roboto(fontSize: 14,color: Colors.white);
  static final  buttonTextStyles =  GoogleFonts.roboto(fontSize: 14,color: AppColors.appTextColor);
  static final  errorTextStyles =  GoogleFonts.roboto(fontSize: 10,color: Colors.red);
  static final  snackBarTextStyles = GoogleFonts.roboto(fontSize: 18,color:Colors.white,fontWeight: FontWeight.bold);
  static final  richTextStyles = GoogleFonts.roboto(fontSize: 18,color:Colors.black,fontWeight: FontWeight.bold);
  static final  simpleTextStyles = GoogleFonts.roboto(fontSize: 14,color:Colors.black);
  
  static final  appMainTextStyles12withmainColor = GoogleFonts.roboto(fontSize: 12,color: AppColors.appMainColor);


  // Main Color Text Styles
  static final  richMainColorTextStyles = GoogleFonts.roboto(fontSize: 18,color:AppColors.appMainColor,fontWeight: FontWeight.bold);
  static final  textFieldMainColorTextStyles =  GoogleFonts.roboto(fontSize: 14,color: AppColors.appMainColor);
  static final  textFieldMainColorBoldTextStyles =  GoogleFonts.roboto(fontSize: 14,color: AppColors.appMainColor,fontWeight: FontWeight.bold);
    static final  appColorTextStyles14 = GoogleFonts.roboto(fontSize: 14,color: Colors.white,fontWeight: FontWeight.w300);
  
  static final  hintTextStyles =  GoogleFonts.roboto(fontSize: 14,color: AppColors.appTextColor.withAlpha(150));
  static final  hintTextWhiteStyles =  GoogleFonts.roboto(fontSize: 14,color: Colors.white70);
  static final  white12 =  GoogleFonts.roboto(fontSize: 12,color: Colors.white);

}