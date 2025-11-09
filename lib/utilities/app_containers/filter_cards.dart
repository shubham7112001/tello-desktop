import 'package:devlog/providers/home_screen_provider.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FilterCards extends StatelessWidget{
  const FilterCards({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeScreenProvider>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: const BoxDecoration(
        color: AppColors.appMainColor,
        borderRadius:  BorderRadius.all(Radius.circular(6))
      ),
      child: TextField(
        onChanged: (value){
          provider.updateUI();
        },
        style: MyAppTextStyles.textFieldWhiteTextStyles,
        controller: provider.filterController,
        decoration: InputDecoration(
          hintText: 'Search cards...',
          hintStyle: MyAppTextStyles.hintTextWhiteStyles,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
  ),
        )
    );
  }
  
}