import 'package:devlog/utilities/app_buttons/app_buttons.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

doneCard({
  int? cardId,
  int? cardNumber,
  String? title,
  Function()? func
}){
  return Container(
    constraints: const BoxConstraints(minHeight: 70),
    width: double.infinity,
    margin: const EdgeInsets.all(8),
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: const BorderRadius.all(Radius.circular(5)),
      border: Border.all(width: 1,color:AppColors.appMainColor),
      boxShadow: [
        BoxShadow(
          color: AppColors.appMainColor.withOpacity(0.5),
          spreadRadius: 1,
          blurRadius:2,
          offset: const Offset(0, 2),
          ),
        ]
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
          Flexible(child: Text("$cardNumber:$title",style: MyAppTextStyles.simpleTextStyles,)),
          Align(
            alignment: Alignment.centerRight,
            child: myAppButton(text: "Add Comment",fun: func,width: 120,height: 20),
          )
        ],),
      );
}