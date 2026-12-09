import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  final String? hintName;
  final bool? hideText;
  const TextFieldWidget({super.key, this.hintName, this.hideText});

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: hideText ?? false,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.buttonColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
        ),
        hintText: hintName,
        hintStyle: boldTextStyle.copyWith(color: AppColors.lightGreyColor),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
        ),
      ),
      style: boldTextStyle.copyWith(color: AppColors.lightGreyColor),
    );
  }
}
