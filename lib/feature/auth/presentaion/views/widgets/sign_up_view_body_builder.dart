import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/sign_up_cubit/sign_up_cubit_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/otp_view.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/sign_up_view_body.dart';

class SignUpViewBodyBuilder extends StatelessWidget {
  const SignUpViewBodyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpFailure) {
          buildErrorSnackBar(message: state.errorMessage, context: context);
        } else if (state is SignUpSuccess) {
          buildSuccessSnackBar(
            message: 'مبروك انشاء الحساب الرجاء التوجه الي البريد للتفعيل ',
            context: context,
          );
          Navigator.pushNamed(context, OtpView.routeName);
        }
      },
      builder: (context, state) {
        return SignUPViewBody(isLoading: state is SignUpLoading ? true : false);
      },
    );
  }
}
