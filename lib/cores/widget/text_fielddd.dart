import 'package:flutter/material.dart';
import 'package:fooodak/cores/style/colors.dart';
import 'package:fooodak/cores/style/text_style.dart';

class TextFielddd extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final void Function(String)? onChanged; // بنضيف الـ onChanged هنا

  const TextFielddd({
    super.key,
    required this.hintText,
    this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.prefixIcon,
    this.onChanged, // ونضيفه في الـ constructor
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: ColorsApp.buttonColor,
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
      onChanged: onChanged, // وبنمرره للـ TextFormField الأصلي
      style: AppTextStyles.font16MediumBlack,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.font14RegularTextFieldColor,
        filled: true,
        fillColor: Colors.transparent,
        prefixIcon: prefixIcon,
        errorStyle: AppTextStyles.font12RegularRed,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: ColorsApp.buttonColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
