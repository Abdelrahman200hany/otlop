import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/app_validation.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_otp_text_feild.dart';
import 'package:otlob/core/widgets/custom_text_bottom.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/validate_email/validate_email_cubit.dart';

class OtpViewBody extends StatefulWidget {
  const OtpViewBody({super.key, required this.isLoading});
  final bool isLoading;

  @override
  State<OtpViewBody> createState() => _OtpViewBodyState();
}

class _OtpViewBodyState extends State<OtpViewBody> {
  String otp = '';
  List<String> otpList = List.filled(6, "");
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'التحقق من الرمز', wantedIconBack: true),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          autovalidateMode: autovalidateMode,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
            child: Column(
              children: [
                SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'أدخل الرمز الذي أرسلناه إلى عنوان بريد التالي Maxxx@email.com',
                    style: AppStyle.styleSemiBold18(context),
                    textAlign: TextAlign.start,
                  ),
                ),
                SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    6,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: CustomOptTextFormField(
                        validator: (p0) => AppValidator.validateOtp(p0),

                        onSaved: (value) {
                          otpList[index] = value!;
                        },
                      ),
                    ),
                  ),
                ),
                // OtpList(),
                SizedBox(height: 30),
                CustomTextBottomWithBackground(
                  isLoading: widget.isLoading,
                  text: 'تحقق من الرمز',
                  ontap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      otp = otpList.join();
                      context.read<ValidateEmailCubit>().ValidteEmail(otp: otp);
                    } else {
                      autovalidateMode = AutovalidateMode.always;
                      setState(() {});
                    }
                  },
                ),
                SizedBox(height: 30),
                CustomTextBottom(
                  text: 'إعادة إرسال الرمز',
                  textColor: AppColor.kPrimaryColordark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
