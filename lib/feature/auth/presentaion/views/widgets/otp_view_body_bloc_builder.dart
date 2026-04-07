
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/feature/auth/presentaion/manager/cubits/validate_email/validate_email_cubit.dart';
import 'package:otlob/feature/auth/presentaion/views/widgets/otp_view_body.dart';

class OtpViewBodyBlocBuilder extends StatelessWidget {
  const OtpViewBodyBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ValidateEmailCubit, ValidateEmailState>(
      listener: (context, state) {
        if (state is ValidateEmailFaulire) {
          buildErrorSnackBar(message: state.erorMessage, context: context);
        }
        if (state is ValidateEmailSuccess) {
          buildSuccessSnackBar(
            message: 'تم تفعيل الحساب ب نجاح',
            context: context,
          );
        }
      },
      builder: (context, state) {
        return  OtpViewBody(
          isLoading:  state is ValidateEmailLoading ? true:false,
        );
      },
    );
  }
}
