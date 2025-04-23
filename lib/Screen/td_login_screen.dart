import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:td_login_register/Core/error_list.dart';
import 'package:td_login_register/Design/my_general_design.dart';
import 'package:td_login_register/Design/my_text_style.dart';
import 'package:td_login_register/Enum/app_state.dart';
import 'package:td_login_register/Model/user_register_formular_model.dart';
import 'package:td_login_register/Screen/register_screen_wrapper.dart';
import 'package:td_login_register/Screen/td_register_screen.dart';
import 'package:td_login_register/State/bloc/login_register_bloc.dart';
import 'package:td_login_register/Widgets/buttons.dart';
import 'package:td_login_register/Widgets/dialogs.dart';
import 'package:td_login_register/Widgets/form_text_field.dart';
import 'package:td_login_register/Widgets/google_sign_in_button.dart';
import 'package:td_login_register/Widgets/remember_me_checkbox.dart';
import 'package:td_login_register/Widgets/text_on_tap.dart';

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

  const MyLoginScreen({
    required this.firebaseAuth,
    required this.screenTitle,
    required this.screenSubTitle,
    required this.screenBackgroundImage,
    required this.showRememberMe,
    required this.onLogin,
    required this.onRegister,
    this.onHelp,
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
  late bool _showRememberMe;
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
    if (kIsWeb) {
      _showRememberMe = false;
    } else {
      _showRememberMe = true;
    }
    _showRememberMe = widget.showRememberMe;
    context.read<LoginRegisterBloc>().add(InitializeEvent(widget.firebaseAuth));
    super.initState();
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
    super.dispose();
  }

  /// Navigate to the register screen
  void _onRegister({
    required BuildContext context,
    required String screenTitle,
    required String screenSubTitle,
    required String screenBackgroundImage,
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
    context.read<LoginRegisterBloc>().add(GoogleSignInEvent());
  }

  ///
  void _listener(BuildContext context, LoginRegisterState state) async {
    if (state.appState == AppState.error) {
      if (state.errorMessage == ErrorList.getErrorMessage('1')) {
        MyDialogs.errorDialogTwoButtons(
          context: context,
          title: state.errorMessage.title,
          message: state.errorMessage.message,
          onPressedLeft: () {
            context
                .read<LoginRegisterBloc>()
                .add(const SendVerificationEmailEvent());
          },
        );
      } else {
        MyDialogs.errorDialog(
          context: context,
          title: state.errorMessage.title,
          message: state.errorMessage.message,
        );
      }
    } else if (state.appState == AppState.info) {
      MyDialogs.infoDialog(
        context: context,
        title: state.errorMessage.title,
        message: state.errorMessage.message,
      );
    } else if (state.appState == AppState.registerSuccess) {
      widget.onRegister(
          userRegisterFormularModel: state.userRegisterFormularModel);
      await MyDialogs.infoDialog(
          context: context,
          title: 'Login',
          message: 'You will be forwarded.',
          onPressed: () {
            widget.onLogin(email: state.userRegisterFormularModel.email);
          });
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
                            color: Colors.white.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: BlocBuilder<LoginRegisterBloc,
                              LoginRegisterState>(
                            builder: (context, state) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ...header(widget.screenTitle,
                                      widget.screenSubTitle),
                                  MyGeneralDesign.heightSpacer(
                                      multiplicator: 3),
                                  ..._userInput(),
                                  MyGeneralDesign.heightSpacer(
                                      multiplicator: 0),

                                  // Remember Me
                                  Row(
                                    children: [
                                      ..._rememberAndHelp(
                                        _showRememberMe,
                                        state.userLoginFormularModel.rememberMe,
                                        widget.onHelp,
                                      ),
                                    ],
                                  ),
                                  MyGeneralDesign.heightSpacer(
                                      multiplicator: 4),
                                  Center(
                                    //padding: const EdgeInsets.only(left: 500),
                                    child: _login(),
                                  ),
                                  MyGeneralDesign.heightSpacer(
                                      multiplicator: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      _registerButton(),
                                      _forgotPasswordButton(),
                                    ],
                                  ),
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

  ///
  Widget _login() {
    return Column(
      children: [
        ConstrainedBox(
            constraints: const BoxConstraints(minWidth: double.infinity),
            child: _loginButton()),
        MyGeneralDesign.heightSpacer(multiplicator: 2),
        ConstrainedBox(
            constraints: const BoxConstraints(minWidth: double.infinity),
            child: GoogleSignInButton(onPressed: _onGoogleSignIn)),
      ],
    );
  }

  ///
  List<Widget> header(String title, String subTitle) {
    return [
      Center(
        child: Text(
          title,
          style: MyTextStyle.title,
        ),
      ),
      Center(
        child: Text(
          subTitle,
          style: MyTextStyle.subtitle,
        ),
      ),
    ];
  }

  ///
  List<Widget> _userInput() {
    return [
      FormTextField(
        hintText: 'Enter Email',
        controller: emailController,
        autofocus: true,
      ),
      MyGeneralDesign.heightSpacer(multiplicator: 3),
      FormTextField(
        hintText: 'Enter Password',
        obscureText: true,
        controller: passwordController,
      ),
    ];
  }

  ///
  List<Widget> _rememberAndHelp(
    bool showRememberMe,
    bool rememberMeCheckBoxValue,
    Function()? onHelp,
  ) {
    return [
      Visibility(
        visible: showRememberMe,
        child: RememberMeCheckbox(
          onRememberMe: (bool? val) => _onRememberMe(rememberMe: val),
          rememberMeCheckBoxValue: rememberMeCheckBoxValue,
        ),
      ),
      Visibility(
        visible: onHelp != null,
        child: TextOnTap(
          text: 'Need Help?',
          onTap: onHelp,
        ),
      ),
    ];
  }

  ///
  TextButton _registerButton() {
    return TextButton(
      onPressed: () => _onRegister(
        context: context,
        screenTitle: widget.screenTitle,
        screenSubTitle: widget.screenSubTitle,
        screenBackgroundImage: widget.screenBackgroundImage,
        onRegister: widget.onRegister,
      ),
      style: const ButtonStyle(),
      child: const Text(
        'Register',
        textAlign: TextAlign.left,
        style: MyTextStyle.button,
      ),
    );
  }

  ///
  TextButton _forgotPasswordButton() {
    return TextButton(
      onPressed: () => _onForgotPassword(email: emailController.text),
      child: const Text(
        'ForgotPassword',
        style: MyTextStyle.button,
      ),
    );
  }

  ///
  Widget _loginButton() {
    return MyButtons.cupertinoIconButton(
      marginValue: 20,
      onPressed: () => _onEmailPasswordSignIn(
        email: emailController.text,
        password: passwordController.text,
      ),
      icon: Icons.login,
      text: 'Login',
    );
  }
}
