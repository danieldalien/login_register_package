import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:td_login_register/Core/error_list.dart';
import 'package:td_login_register/Design/my_general_design.dart';
import 'package:td_login_register/Enum/app_state.dart';
import 'package:td_login_register/Model/user_register_formular_model.dart';
import 'package:td_login_register/Screen/register_screen_wrapper.dart';
import 'package:td_login_register/Screen/td_register_screen.dart';
import 'package:td_login_register/State/bloc/login_register_bloc.dart';
import 'package:td_login_register/Widgets/dialogs.dart';
import 'package:td_login_register/Widgets/login_card.dart';
import 'package:td_login_register/Widgets/my_header.dart';

/// This is the login screen for the app.
/// It is the first screen that is shown to the user.
/// The user can login with his credentials or scan a QR code.
/// From this screen the user can also register a new account.
/// The user can also reset his password.
///
class MyLoginScreen extends StatefulWidget {
  final FirebaseAuth firebaseAuth;
  // Screen title
  final String screenTitle;
  // Screen subtitle
  final String screenSubTitle;
  // Background image
  final String screenBackgroundImage;
  // Show remember me checkbox
  final bool showRememberMe;
  // Callback function for login
  final Function({
    required String email,
  }) onLogin;
  // Callback function for register
  final Function({
    required UserRegisterFormularModel userRegisterFormularModel,
  }) onRegister;

  // Callback for help needed.
  final Function()? onHelp;

  final String? privacyPolicyUrl;

  const MyLoginScreen({
    required this.firebaseAuth,
    required this.screenTitle,
    required this.screenSubTitle,
    required this.screenBackgroundImage,
    required this.showRememberMe,
    required this.onLogin,
    required this.onRegister,
    this.onHelp,
    this.privacyPolicyUrl,
    super.key,
  });

  @override
  State<MyLoginScreen> createState() => _MyLoginScreenState();
}

class _MyLoginScreenState extends State<MyLoginScreen> {
  final FocusNode _focusNode = FocusNode();
  //final TextEditingController emailController =  TextEditingController(text: 'daniel.hoenen@trailerdynamics.de');
  //final TextEditingController passwordController =  TextEditingController(text: '123456');
  final TextEditingController emailController = TextEditingController(text: '');
  final TextEditingController passwordController =
      TextEditingController(text: '');
  bool _init = false;

  /// Sets the values of the email and password text fields.
  ///
  /// The [email] parameter is the email value to be set in the email text field.
  /// The [password] parameter is the password value to be set in the password text field.
  void _setTextFieldValues({required String email, required String password}) {
    if (_init == false) {
      _init = true;
      emailController.text = email;
      passwordController.text = password;
    }
  }

  /// Initializes the state of the [TdLoginScreen].
  /// If the application is running on the web, the [_showRememberMe] flag is set to false.
  /// Otherwise, the [_showRememberMe] flag is set to true.
  /// If the user has chosen to remember their login credentials, the text field values are set
  /// to the stored email and password values retrieved from secure storage.
  /// The [_rememberMeCheckBox] value is also set based on the stored value.
  @override
  void initState() {
    super.initState();
    context.read<LoginRegisterBloc>().add(InitializeEvent(widget.firebaseAuth));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  ///
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// Navigate to the register screen
  void _onRegister({
    required BuildContext context,
    required String screenTitle,
    required String screenSubTitle,
    required String screenBackgroundImage,
    String? privacyPolicyUrl,
    required Function({
      required UserRegisterFormularModel userRegisterFormularModel,
    }) onRegister,
  }) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) => RegisterScreenWrapper(
        registerScreen: MyRegisterScreen(
          screenTitle: screenTitle,
          screenSubTitle: screenSubTitle,
          screenBackgroundImage: screenBackgroundImage,
          onRegister: onRegister,
          firebaseAuth: widget.firebaseAuth,
          privacyPolicyUrl: privacyPolicyUrl,
        ),
      ),
    ));
  }

  ///
  void _onForgotPassword({required String email}) async {
    context.read<LoginRegisterBloc>().add(ForgotPasswordEvent(email));
  }

  ///
  void _onRememberMe({required bool? rememberMe}) {
    context.read<LoginRegisterBloc>().add(const RememberEvent());
  }

  /// Handles key event, so usre can login by pressing enter
  void _handleKeyEvent(KeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.enter) {
      _onEmailPasswordSignIn(
        email: emailController.text,
        password: passwordController.text,
      );
    }
  }

  ///
  Future<void> _onEmailPasswordSignIn({
    required String email,
    required String password,
  }) async {
    context.read<LoginRegisterBloc>().add(EmailPasswordSignInEvent(
          email,
          password,
        ));
  }

  ///
  Future<void> _onGoogleSignIn() async {
    context.read<LoginRegisterBloc>().add(const GoogleSignInEvent(
          kIsWeb,
        ));
  }

  ///
  Future<void> _listener(BuildContext context, LoginRegisterState state) async {
    if (state.appState == AppState.error) {
      if (state.errorMessage == ErrorList.getErrorMessage('1')) {
        await MyDialogs.showErrorDialogTwoButtons(
          context: context,
          title: state.errorMessage.title,
          message: state.errorMessage.message,
          onConfirm: () {
            context
                .read<LoginRegisterBloc>()
                .add(const SendVerificationEmailEvent());
          },
        );
      } else {
        await MyDialogs.showErrorDialog(
          context: context,
          title: state.errorMessage.title,
          message: state.errorMessage.message,
          onPressed: _onResetState,
        );
      }
    } else if (state.appState == AppState.info) {
      await MyDialogs.showInfoDialog(
        context: context,
        title: state.errorMessage.title,
        message: state.errorMessage.message,
        onPressed: _onResetState,
      );
    } else if (state.appState == AppState.registerSuccess) {
      widget.onRegister(
          userRegisterFormularModel: state.userRegisterFormularModel);
      await MyDialogs.showInfoDialog(
        context: context,
        title: 'Login',
        message: 'You will be forwarded.',
        onPressed: _onResetState,
      );
    } else if (state.appState == AppState.loginSuccess) {
      widget.onLogin(email: state.userLoginFormularModel.email);
    }
    if (state.userLoginFormularModel.email.isNotEmpty &&
        state.userLoginFormularModel.password.isNotEmpty) {
      _setTextFieldValues(
        email: state.userLoginFormularModel.email,
        password: state.userLoginFormularModel.password,
      );
    }
  }

  void _onResetState() {
    context.read<LoginRegisterBloc>().add(const OnResetStateEvent());
    Navigator.of(context).pop();
  }

  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Material(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(widget.screenBackgroundImage),
              fit: BoxFit.fill,
            ),
          ),
          child: KeyboardListener(
            focusNode: _focusNode,
            onKeyEvent: _handleKeyEvent,
            child: BlocListener<LoginRegisterBloc, LoginRegisterState>(
              listener: _listener,
              child: Center(
                child: SingleChildScrollView(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(),
                      ),
                      Expanded(
                        flex: MediaQuery.of(context).size.width > 1000 ? 1 : 14,
                        child: Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest
                                .withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: BlocBuilder<LoginRegisterBloc,
                              LoginRegisterState>(
                            builder: (context, state) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  MyHeader(
                                    title: widget.screenTitle,
                                    subtitle: widget.screenSubTitle,
                                  ),
                                  MyGeneralDesign.heightSpacer(
                                      multiplicator: 3),
                                  LoginCard(
                                    emailController: emailController,
                                    passwordController: passwordController,
                                    rememberMe:
                                        state.userLoginFormularModel.rememberMe,
                                    onRememberMeChanged: (bool? val) =>
                                        _onRememberMe(rememberMe: val),
                                    onLogin: () => _onEmailPasswordSignIn(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    ),
                                    onRegister: () => _onRegister(
                                      context: context,
                                      screenTitle: widget.screenTitle,
                                      screenSubTitle: widget.screenSubTitle,
                                      screenBackgroundImage:
                                          widget.screenBackgroundImage,
                                      onRegister: widget.onRegister,
                                      privacyPolicyUrl: widget.privacyPolicyUrl,
                                    ),
                                    onForgotPassword: () => _onForgotPassword(
                                      email: emailController.text,
                                    ),
                                    onGoogleSignIn: _onGoogleSignIn,
                                  )
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
