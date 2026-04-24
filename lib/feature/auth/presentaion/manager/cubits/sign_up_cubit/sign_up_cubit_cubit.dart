import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:otlob/feature/auth/domain/entity/user_entity.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';
// import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';

part 'sign_up_cubit_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.authRepo) : super(SignUpInitial());

  final AuthRepo authRepo;

  Future<void> signUp({required UserEntity userEntity}) async {
    emit(SignUpLoading());
    final result = await authRepo.signupWithEmailAndPassword(
      userEntity: userEntity,
    );
    result.fold(
      (failure) => emit(SignUpFailure(failure.errormessage)),
      (_) => emit(SignUpSuccess()),
    );
  }
}
