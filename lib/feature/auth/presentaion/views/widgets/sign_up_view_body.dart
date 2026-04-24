import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/core/utils/app_validation.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/core/widgets/custom_text_form_feild.dart';
import 'package:otlob/core/widgets/custom_text_form_feild_for_password.dart';
import 'package:otlob/feature/auth/domain/entity/user_entity.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/sign_up_cubit/sign_up_cubit_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/condition_widget.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/have_or_create_new_account.dart';

class SignUPViewBody extends StatefulWidget {
  const SignUPViewBody({super.key, required this.isLoading});
  final bool isLoading;

  @override
  State<SignUPViewBody> createState() => _SignUPViewBodyState();
}

class _SignUPViewBodyState extends State<SignUPViewBody> {
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  bool isChecked = false;
  @override
  void dispose() {
    formKey.currentState?.dispose();
    super.dispose();
  }

  late String firstName, lastName, email, password;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'تسجيل دخول', wantedIconBack: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
          child: Form(
            key: formKey,
            autovalidateMode: autovalidateMode,
            child: Column(
              children: [
                SizedBox(height: 12),

                CustomTextFormFeild(
                  validator: (value) => AppValidator.validateName(value),

                  onSaved: (value) {
                    firstName = value!;
                  },
                  hint: 'الاسم الاول',
                  textInputType: TextInputType.name,
                ),
                SizedBox(height: 16),
                CustomTextFormFeild(
                  validator: (value) => AppValidator.validateName(value),

                  onSaved: (value) {
                    lastName = value!;
                  },
                  hint: 'الاسم الثاني ',
                  textInputType: TextInputType.name,
                ),
                SizedBox(height: 16),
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
                    password = value!.toString();
                  },
                  hint: 'كلمة المرور',
                ),

                SizedBox(height: 16),
                CondtionWidget(
                  onChanged: (value) {
                    setState(() {
                      isChecked = value;
                    });
                  },
                ),
                SizedBox(height: 16),
                CustomTextBottomWithBackground(
                  ontap: () {
                    if (isChecked) {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();

                        context.read<SignUpCubit>().signUp(
                          userEntity: UserEntity(
                            firstname: firstName,
                            lastname: lastName,
                            email: email,
                            password: password,
                          ),
                        );
                      } else {
                        autovalidateMode = AutovalidateMode.always;
                        setState(() {});
                      }
                    } else {
                      buildErrorSnackBar(
                        message: 'يجب الموافقة علي الشروط',
                        context: context,
                      );
                    }
                  },
                  isLoading: widget.isLoading,
                  text: 'إنشاء حساب جديد',
                ),
                SizedBox(height: 16),
                CustomHaveOrCreateNewAcountTextWidget(
                  fristText: 'تمتلك حساب بالفعل ؟ ',
                  secondText: 'تسجيل دخول',
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
