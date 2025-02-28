import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:td_login_register/Core/bloc_factories.dart';
import 'package:td_login_register/Screen/td_register_screen.dart';

class RegisterScreenWrapper extends StatelessWidget {
  final MyRegisterScreen registerScreen;

  const RegisterScreenWrapper({super.key, required this.registerScreen});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocFactories.loginRegisterBloc(),
      ],
      child: registerScreen,
    );
  }
}
