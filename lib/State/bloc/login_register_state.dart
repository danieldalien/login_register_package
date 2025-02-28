part of 'login_register_bloc.dart';

class LoginRegisterState extends Equatable {
  final AppState appState;
  final bool stateTrigger;
  final ErrorMessageModel errorMessage;
  final UserLoginFormularModel userLoginFormularModel;
  final UserRegisterFormularModel userRegisterFormularModel;

  LoginRegisterState({
    this.appState = AppState.idle,
    this.stateTrigger = false,
    ErrorMessageModel? errorMessage,
    UserLoginFormularModel? userLoginFormularModel,
    UserRegisterFormularModel? userRegisterFormularModel,
  })  : errorMessage = errorMessage ?? ErrorMessageModel.empty(),
        userLoginFormularModel =
            userLoginFormularModel ?? UserLoginFormularModel.empty(),
        userRegisterFormularModel =
            userRegisterFormularModel ?? UserRegisterFormularModel.empty();

  LoginRegisterState copyWith({
    AppState? appState,
    bool? stateTrigger,
    String? email,
    ErrorMessageModel? errorMessage,
    UserLoginFormularModel? userLoginFormularModel,
    UserRegisterFormularModel? userRegisterFormularModel,
  }) {
    return LoginRegisterState(
      appState: appState ?? this.appState,
      stateTrigger: stateTrigger ?? this.stateTrigger,
      errorMessage: errorMessage ?? this.errorMessage,
      userLoginFormularModel:
          userLoginFormularModel ?? this.userLoginFormularModel,
      userRegisterFormularModel:
          userRegisterFormularModel ?? this.userRegisterFormularModel,
    );
  }

  @override
  List<Object> get props => [
        appState,
        stateTrigger,
        errorMessage,
        userLoginFormularModel,
        userRegisterFormularModel,
      ];
}
