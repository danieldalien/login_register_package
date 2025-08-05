import 'package:flutter/material.dart';
import 'package:td_login_register/Design/my_general_design.dart';
import 'package:td_login_register/Widgets/form_text_field.dart';
import 'package:td_login_register/Model/error_model.dart';
import 'package:td_login_register/Widgets/m3_icon_button.dart';
import 'package:td_login_register/Widgets/m3_text_button.dart';
import 'package:td_login_register/Widgets/my_checkbox.dart';
import 'package:url_launcher/url_launcher.dart';

/// A card widget containing the registration form fields and actions.
class RegisterCard extends StatelessWidget {
  final String screenTitle;
  final String screenSubTitle;

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController companyController;
  final TextEditingController phoneNumberController;
  final TextEditingController passwordController;
  final TextEditingController passwordVerificationController;

  final Map<String, ErrorMessageModel?> errorTextMap;
  final bool dataUsage;

  /// Called when the "I agree" checkbox changes.
  final ValueChanged<bool?> onDataUsageChanged;

  /// Called when the user taps the Register button.
  final VoidCallback onRegister;

  /// Called when the user taps the Cancel button.
  final VoidCallback onCancel;

  /// The currently selected country (for display).
  final String countryValue;

  final String? privacyPolicyUrl;

  const RegisterCard({
    super.key,
    required this.screenTitle,
    required this.screenSubTitle,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.companyController,
    required this.phoneNumberController,
    required this.passwordController,
    required this.passwordVerificationController,
    required this.errorTextMap,
    required this.dataUsage,
    required this.onDataUsageChanged,
    required this.onRegister,
    required this.onCancel,
    required this.countryValue,
    this.privacyPolicyUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // First Name
        FormTextField(
          hintText: 'Enter First Name',
          labelText: 'First Name',
          controller: firstNameController,
          errorText: errorTextMap['firstName']?.message,
          autofocus: true,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // Last Name
        FormTextField(
          hintText: 'Enter Last Name',
          labelText: 'Last Name',
          controller: lastNameController,
          errorText: errorTextMap['lastName']?.message,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // Email
        FormTextField(
          hintText: 'Enter Email',
          labelText: 'Email',
          controller: emailController,
          errorText: errorTextMap['email']?.message,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // Company
        FormTextField(
          hintText: 'Enter Company Name',
          labelText: 'Company Name',
          controller: companyController,
          errorText: errorTextMap['company']?.message,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // Phone Number (optional)
        FormTextField(
          hintText: 'Phone Number (optional)',
          labelText: 'Phone Number',
          controller: phoneNumberController,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // Password
        FormTextField(
          hintText: 'Enter Password',
          labelText: 'Password',
          controller: passwordController,
          obscureText: true,
          errorText: errorTextMap['password']?.message,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 2),

        // Password Verification
        FormTextField(
          hintText: 'Enter Password Again',
          labelText: 'Password Verification',
          controller: passwordVerificationController,
          obscureText: true,
          errorText: errorTextMap['passwordVerification']?.message,
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 1),

        // Data Usage Checkbox
        Row(
          children: [
            MyCheckbox(
              label: 'I agree to the ',
              value: dataUsage,
              onChanged: onDataUsageChanged,
            ),
            M3TextButton(
              label: 'Data Usage Policy',
              onPressed: _openDataUsagePolicy,
            ),
          ],
        ),

        MyGeneralDesign.heightSpacer(multiplicator: 2),
        SizedBox(
          width: double.infinity,
          child: M3IconButton(
            minHeight: 46,
            label: 'Register',
            icon: Icons.app_registration,
            onPressed: onRegister,
          ),
        ),
        MyGeneralDesign.heightSpacer(multiplicator: 3),
        // Sign In Link
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _signIn(context),
          ],
        ),

        // Register & Cancel Buttons

        MyGeneralDesign.heightSpacer(multiplicator: 2),
      ],
    );
  }

  Future<void> _openDataUsagePolicy() async {
    if (privacyPolicyUrl != null) {
      final uri = Uri.parse(privacyPolicyUrl!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        // Handle error: e.g. show a snackbar
        debugPrint('Could not launch $uri');
      }
    } else {
      // Handle case where no URL is provided
      debugPrint('No Data Usage Policy URL provided');
    }
  }

  Widget _signIn(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account?',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(width: 8), // Spacing between text and button
        // Sign In button
        M3TextButton(
          label: 'Sign In',
          onPressed: onCancel,
        ),
      ],
    );
    // Handle sign-in logic here
  }
}
