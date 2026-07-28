import 'package:flutter/material.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });

  final String text;
  final void Function()? onPressed;

  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: borderColor == null
                  ? BorderSide.none
                  : BorderSide(
                color: borderColor!,
                width: 2,
              ),
            ),
            shadowColor: AppColors.primary,
            elevation: 15,
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              color: textColor ?? AppColors.white,
              fontSize: 19,
              fontWeight: AppFontWeight.light,
            ),
          ),
        ),
      ),
    );
  }
}