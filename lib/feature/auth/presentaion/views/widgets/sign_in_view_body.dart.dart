import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_validation.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_bottom.dart';
import 'package:otlob/core/widgets/custom_text_bottom.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/core/widgets/custom_text_form_feild.dart';
import 'package:otlob/core/widgets/custom_text_form_feild_for_password.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/sign_in_cubit/sign_in_cubit_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/forget_password_view.dart';
import 'package:otlob/feature/auth/presentaion/views/sign_up_view.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/custom_divider.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/have_or_create_new_account.dart';

class SignInViewBody extends StatefulWidget {
  const SignInViewBody({super.key, required this.isLoading});
  final bool isLoading;

  @override
  State<SignInViewBody> createState() => _SignInViewBodyState();
}

class _SignInViewBodyState extends State<SignInViewBody> {
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  late String email, password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'تسجيل دخول'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
          child: Form(
            key: formKey,
            autovalidateMode: autovalidateMode,
            child: Column(
              children: [
                SizedBox(height: 12),

                CustomTextFormFeild(
                  validator: (value) => AppValidator.validateEmail(value),
                  onSaved: (value) {
                    email = value!;
                  },
                  hint: 'البريد الإلكتروني',
                  textInputType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16),
                CustomTextFormFieldForPasswoed(
                  validator: (value) => AppValidator.validatePassword(value),

                  onSaved: (value) {
                    password = value!;
                  },
                ),
                SizedBox(height: 15),
                Align(
                  alignment: Alignment.centerLeft,
                  child: CustomTextBottom(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        ForgetPassWordView.routeName,
                      );
                    },
                    text: 'نسيت كلمة المرور؟',
                    textColor: AppColor.kPrimaryColordark,
                  ),
                ),
                SizedBox(height: 32),
                CustomTextBottomWithBackground(
                  isLoading: widget.isLoading,
                  text: 'تسجيل دخول',
                  ontap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      BlocProvider.of<SignInCubit>(
                        context,
                      ).signIn(email: email, password: password);
                    } else {
                      setState(() {
                        autovalidateMode = AutovalidateMode.always;
                      });
                    }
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
      ),
    );
  }
}
