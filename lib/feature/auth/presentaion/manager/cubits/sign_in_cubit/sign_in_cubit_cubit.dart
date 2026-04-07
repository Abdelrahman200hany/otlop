import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:otlob/feature/auth/domain/repo/auth_repo.dart';

part 'sign_in_cubit_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.authRepo) : super(SignInInitial());

  final AuthRepo authRepo;

  Future<void> signIn({required String email, required String password}) async {
    emit(SignInLoading());
    final result = await authRepo.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    result.fold(
      (failure) => emit(SignInFailure(failure.errormessage)),
      (_) => emit(SignInSuccess()),
    );
  }
}
