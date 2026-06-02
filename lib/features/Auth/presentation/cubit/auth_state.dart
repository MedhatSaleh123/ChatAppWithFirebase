import 'package:equatable/equatable.dart';
import 'package:fire_chat_app/features/Auth/domain/entities/user_entity.dart';

sealed class SignUpState {
  const SignUpState();
}

final class SignUpInitial extends SignUpState {}

final class SignUpLoading extends SignUpState {}

final class SignUpSuccess extends SignUpState {
  final UserEntity user;

  const SignUpSuccess(this.user);
}

final class SignUpFailure extends SignUpState {
  final String message;

  const SignUpFailure(this.message);
}

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final UserEntity user;

  const LoginSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class LoginFailure extends LoginState {
  final String message;

  const LoginFailure(this.message);

  @override
  List<Object?> get props => [message];
}
