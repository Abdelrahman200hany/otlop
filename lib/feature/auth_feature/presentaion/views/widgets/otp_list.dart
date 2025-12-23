import 'package:flutter/material.dart';
import 'package:otlob/core/widgets/custom_otp_text_feild.dart';

class OtpList extends StatelessWidget {
  const OtpList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomOptTextFormField(),
        CustomOptTextFormField(),
        CustomOptTextFormField(),
        CustomOptTextFormField(),
      ],
    );
  }
}
