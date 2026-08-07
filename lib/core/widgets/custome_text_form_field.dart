import 'package:flutter/material.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';

class CustomeTextFormField extends StatelessWidget {
  const CustomeTextFormField({super.key, required this.controller,
    this.prefixIcon, this.suffixIcon, required this.hintText, String? Function(String? value)? validator, this.readOnly = false, this.obscureText = false,});

final TextEditingController controller;
final Widget? prefixIcon;
final Widget? suffixIcon;
final String hintText;
final bool readOnly;
final bool obscureText;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8,right: 8),
      child: TextFormField(
         controller: controller,
         readOnly: readOnly,
        obscuringCharacter: '*',
        obscureText: obscureText,
        style: TextStyle(
          color: AppColors.grey,
          fontSize: 14,
          fontWeight: AppFontWeight.light,
        ),
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey)
          ),
          filled: true,
          fillColor: AppColors.white,
          prefixIcon: prefixIcon,
            prefixIconConstraints: const BoxConstraints(
              minWidth: 24,
              minHeight: 24,
            ),
          suffixIcon: suffixIcon,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 24,
              minHeight: 24,
            ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontWeight: AppFontWeight.extraLight,
            fontSize: 14,
            color: AppColors.grey,

          )
        ),
      ),
    );
  }
}
