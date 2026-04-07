part of 'validate_email_cubit.dart';

@immutable
sealed class ValidateEmailState {}

final class ValidateEmailInitial extends ValidateEmailState {}

final class ValidateEmailLoading extends ValidateEmailState {}

final class ValidateEmailFaulire extends ValidateEmailState {
  final String erorMessage;

  ValidateEmailFaulire({required this.erorMessage});
}

final class ValidateEmailSuccess extends ValidateEmailState {}
