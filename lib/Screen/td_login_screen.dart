// ignore_for_file: use_build_context_synchronously

library td_login_register;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:td_login_register/Design/my_general_design.dart';
import 'package:td_login_register/Screen/td_register_screen.dart';
import 'package:td_login_register/Utility/my_secure_storage.dart';
import 'package:td_login_register/Widgets/buttons.dart';
import 'package:td_login_register/Widgets/dialogs.dart';
import 'package:td_login_register/Widgets/formular_input_widgets.dart';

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
    required String password,
    required bool rememberMe,
  }) onLogin;
  // Callback function for register
  final Function({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String company,
    required String phoneNumber,
    required String country,
  }) onRegister;

  const MyLoginScreen({
    required this.firebaseAuth,
    required this.screenTitle,
    required this.screenSubTitle,
    required this.screenBackgroundImage,
    required this.showRememberMe,
    required this.onLogin,
    required this.onRegister,
    super.key,
  });

  @override
  State<MyLoginScreen> createState() => _MyLoginScreenState();
}

class _MyLoginScreenState extends State<MyLoginScreen> {
  final MySecureStorage _mySecureStorage = MySecureStorage();
  final FocusNode _focusNode = FocusNode();
  bool rememberMeCheckBox = false;
  //final TextEditingController emailController =  TextEditingController(text: 'daniel.hoenen@trailerdynamics.de');
  //final TextEditingController passwordController =  TextEditingController(text: '123456');
  final TextEditingController emailController = TextEditingController(text: '');
  final TextEditingController passwordController =
      TextEditingController(text: '');
  late final bool _showRememberMe;

  /// Checks if the user has previously logged in and selected the "Remember Me" option.
  Future<bool> _checkSecureStorageForUserData() async {
    // Check if the user has previously logged in and selected the "Remember Me" option
    // If so, retrieve the user's email and password from secure storage

    return await _mySecureStorage.getRememberMe();
  }

  /// Retrieves user data from secure storage.
  ///
  /// Returns a [Future] that resolves to a [Map] containing user data.
  /// The user data includes the user's email and password.
  /// The email is retrieved using [_mySecureStorage.getUserMail()] method,
  /// and the password is retrieved using [_mySecureStorage.getPassword()] method.
  Future<Map<String, dynamic>> _getUserDataFromSecureStorage() async {
    Map<String, dynamic> userData = {};
    userData['email'] = await _mySecureStorage.getUserMail();
    userData['password'] = await _mySecureStorage.getPassword();
    userData['rememberMe'] = await _mySecureStorage.getRememberMe();

    return userData;
  }

  /// Sets the user data to secure storage.
  ///
  /// This method is responsible for storing the user's email, password, and rememberMe flag
  /// to secure storage. If rememberMe is false, all stored data will be deleted.
  /// If the provided email, password, and rememberMe flag are the same as the previously stored data,
  /// no action will be taken.
  ///
  /// Parameters:
  /// - email: The user's email.
  /// - password: The user's password.
  /// - rememberMe: A flag indicating whether to remember the user or not.
  ///
  /// Returns: A Future that completes when the user data is stored successfully,
  /// or an error occurs while storing the data.
  Future<void> _setUserDataToSecureStorage(
      {required String email,
      required String password,
      required bool rememberMe}) async {
    String oldMail = await _mySecureStorage.getUserMail();
    String oldPassword = await _mySecureStorage.getPassword();
    bool oldRememberMe = await _mySecureStorage.getRememberMe();

    if (rememberMe == false) {
      _mySecureStorage.deleteAll();

      return;
    }

    if (oldMail == email &&
        oldPassword == password &&
        oldRememberMe == rememberMe) {
      return;
    }

    bool setUserData = await _mySecureStorage.storeUserToSecureStorage(
      userMail: email,
      password: password,
      rememberMe: rememberMe,
    );

    if (!setUserData) {
      MyDialogs.errorDialog(
          context: context, title: 'Failure', message: 'Failed to Store Data');
      _mySecureStorage.deleteAll();
    }
  }

  /// Sets the values of the email and password text fields.
  ///
  /// The [email] parameter is the email value to be set in the email text field.
  /// The [password] parameter is the password value to be set in the password text field.
  void _setTextFieldValues({required String email, required String password}) {
    emailController.text = email;
    passwordController.text = password;
  }

  /// Initializes the state of the [TdLoginScreen].
  /// If the application is running on the web, the [_showRememberMe] flag is set to false.
  /// Otherwise, the [_showRememberMe] flag is set to true.
  /// If the user has chosen to remember their login credentials, the text field values are set
  /// to the stored email and password values retrieved from secure storage.
  /// The [rememberMeCheckBox] value is also set based on the stored value.
  @override
  void initState() {
    if (kIsWeb) {
      _showRememberMe = false;
    } else {
      _showRememberMe = true;

      _checkSecureStorageForUserData().then((bool rememberMe) {
        if (rememberMe) {
          _getUserDataFromSecureStorage().then((Map<String, dynamic> userData) {
            _setTextFieldValues(
              email: userData['email'],
              password: userData['password'],
            );
            setState(() {
              rememberMeCheckBox = userData['rememberMe'];
            });
          });
        }
      });
    }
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

  ///
  /// Handles the login process.
  ///
  /// This method takes in the [email], [password], and [rememberMe] parameters
  /// and attempts to log in the user using the provided credentials.
  /// If the login is successful, the [onLogin] callback function is called.
  /// If the user's email is not verified, an email verification link is sent
  /// and an error dialog is displayed.
  /// If there is an error during the login process, an error dialog is displayed
  /// with the corresponding error message.
  ///
  Future<void> _onLogin({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    MyDialogs.loadingDialog(context, 'Logging in...');
    // Normalize the email address
    email = email.trim();
    email = email.toLowerCase();

    try {
      UserCredential userCredential = await widget.firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);
      User? user = userCredential.user;
      Navigator.of(context).pop(); // Close the loading dialog
      if (user != null) {
        // Check if the user's email is verified
        if (user.emailVerified == false) {
          MyDialogs.errorDialogTwoButtons(
            context: context,
            title: 'Failure',
            message:
                'Email is not verified, sent verification link again? (Check your spam folder)',
            buttonTextLeft: 'Send Again',
            onPressedLeft: () async {
              await user.sendEmailVerification();
              Navigator.of(context).pop(); // Close the error dialog
            },
          );
        } else {
          // Login was Successful, we store data id needed and we call the callback function
          _setUserDataToSecureStorage(
              email: email, password: password, rememberMe: rememberMe);
          widget.onLogin(
              email: email, password: password, rememberMe: rememberMe);
        }
      }
    } on FirebaseAuthException catch (e) {
      Navigator.of(context).pop(); // Close the loading dialog
      String errorMessage = '';
      if (e.code == 'user-not-found') {
        errorMessage = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Wrong password provided for that user.';
      } else {
        errorMessage = e.message!;
      }
      MyDialogs.errorDialog(
          context: context, title: 'Failure', message: errorMessage);
    }
  }

  /// Navigate to the register screen
  void _onRegister({
    required BuildContext context,
    required String screenTitle,
    required String screenSubTitle,
    required String screenBackgroundImage,
    required Function(
            {required String firstName,
            required String lastName,
            required String email,
            required String password,
            required String company,
            required String phoneNumber,
            required String country})
        onRegister,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MyRegisterScreen(
          screenTitle: screenTitle,
          screenSubTitle: screenSubTitle,
          screenBackgroundImage: screenBackgroundImage,
          onRegister: onRegister,
          firebaseAuth: widget.firebaseAuth,
        ),
      ),
    );
  }

  ///
  /// Sends a password reset email to the specified [email].
  ///
  /// This method uses the [firebaseAuth] instance to send a password reset email
  /// to the provided [email]. If the email is valid and associated with an existing
  /// user account, a password reset link will be sent to the user's email address.
  /// The user can then use the link to reset their password.
  ///
  /// If the email is not valid or there is no user account associated with it,
  /// an error dialog will be displayed with the corresponding error message.
  ///
  /// Throws a [FirebaseAuthException] if an error occurs while sending the
  /// password reset email.
  void _onForgotPassword({required String email}) async {
    try {
      await widget.firebaseAuth.sendPasswordResetEmail(email: email);
      MyDialogs.infoDialog(
        context: context,
        title: 'Check your emails',
        message:
            'We sent you a link to reset your password, this can take a moment, please check also your spam folder.',
      );
    } on FirebaseAuthException catch (e) {
      // Handle errors accordingly
      MyDialogs.errorDialog(
        context: context,
        title: 'Failure',
        message: e.message!,
      );
    }
  }

  ///
  /// Callback function for the "Remember Me" checkbox.
  /// Updates the state of the checkbox based on the provided [rememberMe] value.
  /// If [rememberMe] is null, the checkbox state is set to false by default.
  /// Otherwise, the checkbox state is set to the value of [rememberMe].
  void _onRememberMe({required bool? rememberMe}) {
    rememberMe ??= false;

    setState(() {
      rememberMeCheckBox = rememberMe!;
    });
  }

  /// Handles key event, so usre can login by pressing enter
  void _handleKeyEvent(KeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.enter) {
      _onLogin(
          email: emailController.text,
          password: passwordController.text,
          rememberMe: rememberMeCheckBox);
    }
  }

  /// Builds the login screen widget.
  ///
  /// This method returns a [Scaffold] widget that contains the login screen UI.
  /// The UI consists of a background image, a login form, and buttons for login, registration, and password recovery.
  /// The background image is set using the [widget.screenBackgroundImage] property.
  /// The login form includes text fields for email and password input, as well as an optional "Remember Me" checkbox.
  /// The login button triggers the [_onLogin] method with the entered email, password, and rememberMeCheckBox values.
  /// The registration button triggers the [_onRegister] method with the current context and screen details.
  /// The password recovery button triggers the [_onForgotPassword] method with the entered email.
  ///
  /// The UI is structured using a combination of [Container], [Column], [Row], [Expanded], and [Center] widgets.
  /// The login form is styled with a white background, rounded corners, and opacity of 0.8.
  /// Text styles are applied to the screen title, subtitle, and button labels.
  /// The "Register" and "ForgotPassword" buttons have underline text decoration.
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
            child: Center(
              child: SingleChildScrollView(
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(),
                    ),
                    Expanded(
                      flex: 14,
                      child: Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                widget.screenTitle,
                                style: const TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Center(
                              child: Text(
                                widget.screenSubTitle,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                            MyGeneralDesign.heightSpacer(multiplicator: 3),
                            MyFormularInputWidgets.formTextField(
                              hintText: 'Enter Email',
                              controller: emailController,
                              autofocus: true,
                            ),
                            MyGeneralDesign.heightSpacer(multiplicator: 3),
                            MyFormularInputWidgets.formTextField(
                                hintText: 'Enter Password',
                                obscureText: true,
                                controller: passwordController),
                            MyGeneralDesign.heightSpacer(multiplicator: 4),

                            // Remember Me
                            Visibility(
                              visible: _showRememberMe,
                              child: Row(
                                //crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'RememberMe',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                  Checkbox(
                                    onChanged: (bool? value) {
                                      _onRememberMe(rememberMe: value);
                                    },
                                    value: rememberMeCheckBox,
                                  ),
                                ],
                              ),
                            ),
                            MyGeneralDesign.heightSpacer(multiplicator: 4),
                            Center(
                              //padding: const EdgeInsets.only(left: 500),
                              child: Column(
                                //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  _loginButton(),
                                ],
                              ),
                            ),
                            MyGeneralDesign.heightSpacer(multiplicator: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _registerButton(),
                                _forgotPasswordButton(),
                              ],
                            ),
                          ],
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
    );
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
        style: TextStyle(
          decoration: TextDecoration.underline,
          color: Color(0xff4c505b),
          fontSize: 18,
        ),
      ),
    );
  }

  ///
  TextButton _forgotPasswordButton() {
    return TextButton(
      onPressed: () => _onForgotPassword(email: emailController.text),
      child: const Text(
        'ForgotPassword',
        style: TextStyle(
          decoration: TextDecoration.underline,
          color: Color(0xff4c505b),
          fontSize: 18,
        ),
      ),
    );
  }

  ///
  Widget _loginButton() {
    return MyButtons.cupertinoIconButton(
      marginValue: 20,
      onPressed: () => _onLogin(
          email: emailController.text,
          password: passwordController.text,
          rememberMe: rememberMeCheckBox),
      icon: Icons.login,
      text: 'Login',
    );
  }
}
