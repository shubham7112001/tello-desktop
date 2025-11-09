
import 'package:devlog/screens/HomeScreen/home_screen.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_containers/filter_cards.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:devlog/utilities/utils/custom_drop_down.dart';
import 'package:devlog/utilities/utils/teams_drop_down.dart';
import 'package:flutter/material.dart';


  PreferredSizeWidget myCustomAppBar({
  required BuildContext context,
  bool? isBackButton,
  required String title,
  Color? color,
  bool? isDropDownOptionProvided,
  Function? function,
  bool isAction = false,
}) {
  return PreferredSize(
    preferredSize: const Size.fromHeight(56),
    child: SafeArea(
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          gradient: AppColors.boardDropDownItemGradient,
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // Back button or custom dropdown menu (left-aligned)
            SizedBox(
              width: 150,
              child: isBackButton != null && isBackButton
                  ? IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                    )
                  : const FilterCards(),
            ),

            // Title (centered)
            Center(
              child: Text(
                title,
                style: MyAppTextStyles.appBarTextStyles,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Optional action buttons (right-aligned)
            if (isAction)
              const Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TeamsDropdownMenu(),
                    SizedBox(width: 20),
                    CustomDropdownMenu(),
                    SizedBox(width: 10),
                  ],
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
