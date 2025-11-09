import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

myAppDialog(){
  return Dialog(
      insetPadding: const EdgeInsets.only(top: kToolbarHeight),
      alignment: Alignment.topCenter,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: Colors.white,
            borderRadius: BorderRadius.circular(4.0)),
        child: const Center(child: CircularProgressIndicator(
          color: AppColors.appMainColor,
        ),)
      ),
    );
}