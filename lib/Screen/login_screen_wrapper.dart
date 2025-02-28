import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:td_login_register/Core/bloc_factories.dart';
import 'package:td_login_register/Screen/td_login_screen.dart';

class LoginScreenWrapper extends StatelessWidget {
  final MyLoginScreen loginScreen;

  const LoginScreenWrapper({super.key, required this.loginScreen});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocFactories.loginRegisterBloc(),
      ],
      child: loginScreen,
    );
  }
}
