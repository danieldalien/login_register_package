part of 'login_register_bloc.dart';

abstract class LoginRegisterEvent extends Equatable {
  const LoginRegisterEvent();

  @override
  List<Object> get props => [];
}

class InitializeEvent extends LoginRegisterEvent {
  final FirebaseAuth auth;

  const InitializeEvent(this.auth);

  @override
  List<Object> get props => [auth];
}

class RememberEvent extends LoginRegisterEvent {
  const RememberEvent();

  @override
  List<Object> get props => [];
}

class ForgotPasswordEvent extends LoginRegisterEvent {
  final String email;

  const ForgotPasswordEvent(this.email);

  @override
  List<Object> get props => [email];
}

class RegisterEvent extends LoginRegisterEvent {
  final UserRegisterFormularModel userRegisterFormularModel;

  const RegisterEvent(this.userRegisterFormularModel);

  @override
  List<Object> get props => [userRegisterFormularModel];
}

class GoogleSignInEvent extends LoginRegisterEvent {
  final bool isWeb;
  const GoogleSignInEvent(
    this.isWeb,
  );

  @override
  List<Object> get props => [
        isWeb,
      ];
}

class EmailPasswordSignInEvent extends LoginRegisterEvent {
  final String email;
  final String password;

  const EmailPasswordSignInEvent(
    this.email,
    this.password,
  );

  @override
  List<Object> get props => [
        email,
        password,
      ];
}

class SendVerificationEmailEvent extends LoginRegisterEvent {
  const SendVerificationEmailEvent();

  @override
  List<Object> get props => [];
}

class OnResetStateEvent extends LoginRegisterEvent {
  const OnResetStateEvent();

  @override
  List<Object> get props => [];
}
