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
    this.borderWidth = 0,
  });

  final String text;
  final void Function()? onPressed;

  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final double borderWidth;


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
                width: 1,
              ),
            ),
            shadowColor: AppColors.primary,
            elevation: 6,
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              color: textColor ?? AppColors.white,
              fontSize: 20,
              fontWeight: AppFontWeight.regular,
            ),
          ),
        ),
      ),
    );
  }
}