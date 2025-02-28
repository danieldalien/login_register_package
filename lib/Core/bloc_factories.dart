import 'package:td_login_register/State/bloc/login_register_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocFactories {
  // Private static instances to hold the initialized BLoCs
  static LoginRegisterBloc? _loginRegisterBloc;

  // Getter for LoginRegisterBloc
  static BlocProvider<LoginRegisterBloc> loginRegisterBloc() {
    _loginRegisterBloc ??= LoginRegisterBloc();
    return BlocProvider<LoginRegisterBloc>.value(
      value: _loginRegisterBloc!,
    );
  }

  // Optional: Method to dispose all BLoCs safely
  static void dispose() {
    _loginRegisterBloc?.close();
    _loginRegisterBloc = null;
  }
}
