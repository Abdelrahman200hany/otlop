import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';

part 'validate_email_state.dart';

class ValidateEmailCubit extends Cubit<ValidateEmailState> {
  ValidateEmailCubit(this.authRepo) : super(ValidateEmailInitial());

  final AuthRepo authRepo;
  Future<void> ValidteEmail({required String otp}) async {
    emit(ValidateEmailLoading());

    var result = await authRepo.validateEmail(otp: otp);

    result.fold(
      (fauilre) {
        emit(ValidateEmailFaulire(erorMessage: fauilre.errormessage));
      },
      (e) {
        emit(ValidateEmailSuccess());
      },
    );
  }
}
