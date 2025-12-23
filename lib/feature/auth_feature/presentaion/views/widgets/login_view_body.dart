import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_bottom.dart';
import 'package:otlob/core/widgets/custom_text_bottom.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/core/widgets/custom_text_form_feild.dart';
import 'package:otlob/core/widgets/custom_text_form_feild_for_password.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/forget_password_view.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/sign_up_view.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/widgets/custom_divider.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/widgets/have_or_create_new_account.dart';
import 'package:otlob/feature/home/presentation/views/home_view.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'تسجيل دخول'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
          child: Column(
            children: [
              SizedBox(height: 12),

              CustomTextFormFeild(
                hint: 'البريد الإلكتروني',
                textInputType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              CustomTextFormFieldForPasswoed(),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomTextBottom(
                  onPressed: () {
                    Navigator.pushNamed(context, ForgetPassWordView.routeName);
                  },
                  text: 'نسيت كلمة المرور؟',
                  textColor: AppColor.kPrimaryColordark,
                ),
              ),
              SizedBox(height: 32),
              CustomTextBottomWithBackground(
                text: 'تسجيل دخول',
                ontap: () {
                  Navigator.pushNamed(context, HomeView.routeName);
                },
              ),
              SizedBox(height: 32),
              CustomHaveOrCreateNewAcountTextWidget(
                fristText: 'لا تمتلك حساب ؟ ',
                secondText: 'قم أنشاء حساب',
                onTap: () {
                  Navigator.pushNamed(context, SignUPView.routeName);
                },
              ),
              SizedBox(height: 32),
              CustomDivider(),
              SizedBox(height: 32),
              CustomBottom(
                text: 'تسجيل بواسطة جوجل',
                icon: SvgPicture.asset(Assets.imageSocialIconsGoogle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
