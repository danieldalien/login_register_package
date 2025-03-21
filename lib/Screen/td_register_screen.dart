import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:td_login_register/Design/my_general_design.dart';
import 'package:td_login_register/Enum/app_state.dart';
import 'package:td_login_register/Model/error_model.dart';
import 'package:td_login_register/Model/user_register_formular_model.dart';
import 'package:td_login_register/State/bloc/login_register_bloc.dart';
import 'package:td_login_register/Utility/my_validators.dart';
import 'package:td_login_register/Widgets/buttons.dart';
import 'package:td_login_register/Widgets/dialogs.dart';
import 'package:td_login_register/Widgets/form_text_field.dart';
import 'package:td_login_register/Widgets/formular_input_widgets.dart';

class MyRegisterScreen extends StatefulWidget {
  final String screenTitle;
  final String screenSubTitle;
  final String screenBackgroundImage;
  final FirebaseAuth firebaseAuth;

  ///
  final Function({
    required UserRegisterFormularModel userRegisterFormularModel,
  }) onRegister;

  ///
  const MyRegisterScreen({
    required this.screenTitle,
    required this.screenSubTitle,
    required this.screenBackgroundImage,
    required this.firebaseAuth,
    required this.onRegister,
    super.key,
  });

  @override
  State<MyRegisterScreen> createState() => _MyRegisterScreenState();
}

class _MyRegisterScreenState extends State<MyRegisterScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordVerificationController =
      TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  String countryValue = 'Germany';
  bool _dataUsage = false;

  /// A map that stores error text for various fields in the registration form.
  /// The keys represent the field names, and the values represent the corresponding error text.
  Map<String, ErrorMessageModel?> errorTextMap = {
    'firstName': null,
    'lastName': null,
    'email': null,
    'password': null,
    'passwordVerification': null,
    'phoneNumber': null,
    'company': null,
    'dataUsage': null,
  };

  /// Pops back to login screen
  void _onCancel() {
    Navigator.pop(context);
  }

  ///
  /// Handles the registration process.
  ///
  /// This method takes in various parameters such as [firstName], [lastName], [email], [password],
  /// [passwordVerification], [phoneNumber], [company], and [country] to perform the registration.
  /// It validates the input fields using the [MyValidators] class and stores any error messages
  /// in the [errorTextMap]. If there are any errors, it returns early.
  ///
  /// If there are no errors, it attempts to sign up the user to Firebase using the provided [email]
  /// and [password]. If there is an error during the sign-up process, it displays an error dialog
  /// to the user. Otherwise, it calls the [onRegister] function from the parent widget with the
  /// provided registration details.
  ///
  void _onRegister({
    required BuildContext context,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String passwordVerification,
    required String phoneNumber,
    required String company,
    required String country,
    required bool dataUsage,
  }) async {
    bool hasError = false;
    email = email.trim();
    email = email.toLowerCase();

    errorTextMap['firstName'] =
        MyValidators.validateFieldNotEmty(firstName, 'first name');

    errorTextMap['lastName'] =
        MyValidators.validateFieldNotEmty(lastName, 'last name');

    errorTextMap['email'] = MyValidators.validateEmail(email);

    if (errorTextMap['email'] == null) {
      errorTextMap['email'] = MyValidators.isValidFirebaseKey(email);
    }
    errorTextMap['password'] =
        MyValidators.validatePassword(password, passwordVerification);

    errorTextMap['company'] =
        MyValidators.validateFieldNotEmty(company, 'company');

    if (!_dataUsage) {
      errorTextMap['dataUsage'] = ErrorMessageModel.uniqueError(
          'Data Usage', 'Please agree to the use of your data');
      await MyDialogs.errorDialog(
          context: context,
          title: 'Failure',
          message: errorTextMap['dataUsage']!.message);
      return;
    }

    // Check if there are any errors
    errorTextMap.forEach((key, value) {
      if (value != null) {
        hasError = true;
        // There is an error so we return
        setState(() {});
        return;
      }
    });
    if (hasError) {
      return;
    }
    context.read<LoginRegisterBloc>().add(RegisterEvent(
          UserRegisterFormularModel(
              firstName: _capitalizeFirstLetter(firstName),
              lastName: _capitalizeFirstLetter(lastName),
              email: email,
              password: password,
              phoneNumber: phoneNumber,
              company: company,
              country: country,
              confirmPassword: passwordVerification),
        ));
  }

  ///
  @override
  void initState() {
    super.initState();
  }

  ///
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordVerificationController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneNumberController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  ///
  void _confirmRegistration() {
    // Confirm registration
    Navigator.pop(context);
  }

  ///
  void _listener(BuildContext context, LoginRegisterState state) async {
    if (state.appState == AppState.error) {
      MyDialogs.errorDialog(
        context: context,
        title: 'Error',
        message: state.errorMessage.message,
      );
    } else if (state.appState == AppState.registerSuccess) {
      await MyDialogs.infoDialog(
        context: context,
        title: 'Info',
        message: state.errorMessage.message,
        onPressed: _confirmRegistration,
      );
      print('User registered');
      widget.onRegister(
        userRegisterFormularModel: state.userRegisterFormularModel,
      );
    }
  }

  ///
  String _capitalizeFirstLetter(String text) {
    if (text.isEmpty) {
      return text;
    }
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Builds the register screen widget.
  ///
  /// This widget displays a registration form with various input fields such as first name, last name, email, password, etc.
  /// The user can enter their information and register by clicking the "Register" button.
  /// The widget also provides a "Cancel" button to cancel the registration process.
  ///
  /// The [widget] parameter contains the necessary data for rendering the screen, such as the background image, title, and subtitle.
  ///
  /// Returns a [Material] widget containing the register screen UI.
  ///
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(widget.screenBackgroundImage),
            fit: BoxFit.cover,
          ),
        ),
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
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(35),
                          margin: const EdgeInsets.all(40),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: Text(
                                  widget.screenTitle,
                                  style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Center(
                                child: Text(
                                  widget.screenSubTitle,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                              MyGeneralDesign.heightSpacer(),
                              FormTextField(
                                hintText: 'Enter First Name',
                                controller: _firstNameController,
                                errorText: errorTextMap['firstName']?.message,
                                autofocus: true,
                              ),
                              MyGeneralDesign.heightSpacer(),
                              // Enter Last Name
                              FormTextField(
                                hintText: 'Enter Last Name',
                                controller: _lastNameController,
                                errorText: errorTextMap['lastName']?.message,
                              ),
                              MyGeneralDesign.heightSpacer(),
                              // Enter Email
                              FormTextField(
                                hintText: 'Enter Email',
                                controller: _emailController,
                                errorText: errorTextMap['email']?.message,
                              ),
                              MyGeneralDesign.heightSpacer(),
                              FormTextField(
                                hintText: 'Enter Company Name',
                                controller: _companyController,
                                errorText: errorTextMap['company']?.message,
                              ),
                              MyGeneralDesign.heightSpacer(),
                              FormTextField(
                                hintText: 'Phone Number (optional)',
                                controller: _phoneNumberController,
                              ),
                              MyGeneralDesign.heightSpacer(),
                              FormTextField(
                                hintText: 'Enter Password',
                                controller: _passwordController,
                                obscureText: true,
                                errorText: errorTextMap['password']?.message,
                              ),
                              MyGeneralDesign.heightSpacer(),
                              FormTextField(
                                hintText: 'Enter Password Again',
                                controller: _passwordVerificationController,
                                obscureText: true,
                              ),

                              MyGeneralDesign.heightSpacer(multiplicator: 1),
                              MyFormularInputWidgets.myCheckbox(
                                  label: ' I agree to the use \n of my data',
                                  value: _dataUsage,
                                  onChanged: (p0) {
                                    setState(() {
                                      _dataUsage = p0 ?? false;
                                    });
                                  }),
                              MyGeneralDesign.heightSpacer(multiplicator: 2),
                              Center(
                                child: Column(
                                  children: [
                                    MyButtons.cupertinoIconButton(
                                      marginValue: 0,
                                      onPressed: () => _onRegister(
                                        context: context,
                                        firstName: _firstNameController.text,
                                        lastName: _lastNameController.text,
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                        passwordVerification:
                                            _passwordVerificationController
                                                .text,
                                        phoneNumber:
                                            _phoneNumberController.text,
                                        company: _companyController.text,
                                        country: countryValue,
                                        dataUsage: _dataUsage,
                                      ),
                                      icon: Icons.app_registration,
                                      text: 'Register',
                                    ),
                                    MyGeneralDesign.heightSpacer(),
                                    MyButtons.cupertinoIconButton(
                                      marginValue: 0,
                                      onPressed: _onCancel,
                                      icon: Icons.cancel,
                                      text: 'Cancel',
                                    ),
                                  ],
                                ),
                              ),
                              MyGeneralDesign.heightSpacer(multiplicator: 2),
                            ],
                          ),
                        ),
                      ],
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
    );
  }
}
