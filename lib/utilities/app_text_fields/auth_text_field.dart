import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

 authTextField({
  required String hintText,
  required TextEditingController controller,
  bool? mainColor,
  String? initialText,
  bool? isProtected,
  bool? showVisibilityIcon,  // New parameter
}) {
  controller.text = initialText ?? "";

  ValueNotifier<bool> isObscured = ValueNotifier<bool>(isProtected ?? false);

  return SizedBox(
    width: 300,
    child: ValueListenableBuilder<bool>(
      valueListenable: isObscured,
      builder: (context, value, child) {
        return TextField(
          controller: controller,
          obscureText: value,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: mainColor == true
                ? MyAppTextStyles.textFieldMainColorTextStyles
                : MyAppTextStyles.textFieldTextStyles,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(color: AppColors.appMainColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(color: AppColors.appMainColor),
            ),
            contentPadding: const EdgeInsets.all(16.0),
            suffixIcon: showVisibilityIcon == true
                ? IconButton(
                    icon: Icon(
                      value ? Icons.visibility : Icons.visibility_off,
                      color: AppColors.appMainColor,
                    ),
                    onPressed: () {
                      isObscured.value = !isObscured.value;
                    },
                  )
                : null,
          ),
          style: mainColor == true
              ? MyAppTextStyles.textFieldMainColorBoldTextStyles
              : MyAppTextStyles.textFieldTextStyles,
        );
      },
    ),
  );
}
