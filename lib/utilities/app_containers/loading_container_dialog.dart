import 'package:devlog/screens/waiting_screen.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class LoadingDialogContainer extends StatelessWidget {
  const LoadingDialogContainer({super.key, this.width = 400, this.height = 400, this.bgColor});
  final double? width;
  final double? height;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          color: bgColor ?? AppColors.appMainColor.withAlpha(100),
        ),
      child: Center(
        child: Container(
          height: 200,
          width: 200,
            decoration: const BoxDecoration(
            borderRadius:  BorderRadius.all(Radius.circular(5)),
            color: AppColors.appMainColor
          ),
          child: const WaitingScreen()),
      )
    );
  }
}