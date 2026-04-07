import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';

class CustomTextFormFeild extends StatelessWidget {
  const CustomTextFormFeild({
    super.key,
    required this.hint,
    this.suffixIcon,
    required this.textInputType,
    this.isHidden = false,
    this.onSaved,
    this.validator,
  });
  final String? Function(String?)? validator;

  final String hint;
  final IconButton? suffixIcon;
  final TextInputType textInputType;
  final bool isHidden;

  final void Function(String?)? onSaved;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      onSaved: onSaved,
      obscureText: isHidden,
      keyboardType: textInputType,
      decoration: InputDecoration(
        fillColor: const Color(0xffF9FAFA),

        filled: true,
        hintText: hint,
        hintStyle: AppStyle.styleBold13(context),
        suffixIcon: suffixIcon,

        border: buildBoreder(),

        enabledBorder: buildBoreder(),
        focusedBorder: buildBoreder(),
      ),
    );
  }
}

OutlineInputBorder buildBoreder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: BorderSide(width: 1, color: const Color(0xFFE6E9E9)),
  );
}
