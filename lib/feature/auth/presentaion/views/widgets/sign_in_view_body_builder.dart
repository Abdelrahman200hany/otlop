import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/sign_in_cubit/sign_in_cubit_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/sign_in_view_body.dart.dart';
import 'package:otlob/feature/main_view/presentaion/views/main_view.dart';

class SignInViewBodyBuilder extends StatelessWidget {
  const SignInViewBodyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state is SignInFailure) {
          buildErrorSnackBar(message: state.errorMessage, context: context);
        }
        if (state is SignInSuccess) {
          buildSuccessSnackBar(
            message: 'تم تسجيل الدخول بنجاح',
            context: context,
          );
          Navigator.pushNamed(context, MainView.routeName);
        }
      },
      builder: (context, state) {
        return SignInViewBody(isLoading: state is SignInLoading ? true : false);
      },
    );
  }
}
