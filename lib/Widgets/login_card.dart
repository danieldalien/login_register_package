import 'package:flutter/material.dart';
import 'package:td_login_register/Design/my_general_design.dart';
import 'package:td_login_register/Widgets/form_text_field.dart';
import 'package:td_login_register/Widgets/google_sign_in_button.dart';
import 'package:td_login_register/Widgets/m3_icon_button.dart';
import 'package:td_login_register/Widgets/m3_text_button.dart';
import 'package:td_login_register/Widgets/my_checkbox.dart';
import 'package:td_login_register/Widgets/separator.dart';

class LoginCard extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool rememberMe;
  final ValueChanged<bool?> onRememberMeChanged;
  final VoidCallback onLogin;
  final VoidCallback onRegister;
  final VoidCallback onForgotPassword;
  final VoidCallback onGoogleSignIn;
  const LoginCard({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.rememberMe,
    required this.onRememberMeChanged,
    required this.onLogin,
    required this.onRegister,
    required this.onForgotPassword,
    required this.onGoogleSignIn,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormTextField(
          hintText: 'Enter Email',
          labelText: 'Email',
          controller: emailController,
          autofocus: true,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 3),
        FormTextField(
          hintText: 'Enter Password',
          labelText: 'Password',
          obscureText: true,
          controller: passwordController,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _rememberMeCheckBox(
              value: rememberMe,
              onChanged: onRememberMeChanged,
            ),
            _forgotPasswordButton(context),
          ],
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),
        _loginButton(),
        MyGeneralDesign.heightSpacer(multiplicator: 2),
        const Separator(
          text: 'Or login with',
          height: 2,
          thickness: 1,
          color: Colors.grey,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),
        _googleSignInButton(context),
        MyGeneralDesign.heightSpacer(multiplicator: 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [_registerButton(context)],
        ),
      ],
    );
  }

  Widget _loginButton() {
    return SizedBox(
      width: double.infinity,
      child: M3IconButton(
        minHeight: 46,
        label: 'Login',
        icon: Icons.login,
        onPressed: () {
          // Handle login action
          onLogin();
        },
      ),
    );
  }

  Widget _googleSignInButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: GoogleSignInButton(
        minHeight: 46,
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        onPressed: () {
          // Handle Google Sign-In action
          onGoogleSignIn();
        },
      ),
    );
  }

  Widget _registerButton(BuildContext context) {
    return Row(
      children: [
        Text(
          'Don\'t have an account?',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(width: 8), // Spacing between text and button
        // Register button
        M3TextButton(
          label: 'Register here',
          onPressed: onRegister,
        ),
      ],
    );
  }

  Widget _forgotPasswordButton(BuildContext context) {
    return M3TextButton(
      label: 'Forgot Password',
      onPressed: onForgotPassword,
    );
  }

  Widget _rememberMeCheckBox({
    required bool value,
    required ValueChanged<bool?> onChanged,
    String label = 'Remember Me',
  }) {
    return MyCheckbox(
      value: value,
      onChanged: onChanged,
      label: label,
    );
  }
}
