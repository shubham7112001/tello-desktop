import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

customIndicator(){
  return const Center(
    child: CircularProgressIndicator(
      color: AppColors.appMainColor,
      
    ),
  );
}