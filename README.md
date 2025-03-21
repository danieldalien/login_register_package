# Dependencies
dependencies:<br>
  bloc: ^8.1.2<br>
  csc_picker: ^0.2.7<br>
  equatable: ^2.0.5<br>
  firebase_auth: ^4.16.0<br>
  flutter:<br>
    sdk: flutter<br>
  flutter_secure_storage: ^9.0.0<br>


# MyLoginScreen Class Documentation

## Setup
Add in your app in info.plist :
<key>CFBundleURLTypes</key>
	<array>
	<dict>
		<key>CFBundleTypeRole</key>
		<string>Editor</string>
		<key>CFBundleURLSchemes</key>
		<array>
		<string>You Key from 2AuthO Google cloud</string>
		</array>
	</dict>
	</array>

Add to index.html in the web folrder:
  <meta name="google-signin-client_id" content="You Key from 2AuthO Google cloud">


## Overview
MyLoginScreen is a StatefulWidget in a Flutter application designed for user authentication. It serves as the initial screen where users can log in using their credentials, register for a new account, or reset their password. The class encapsulates the UI elements and logic necessary for these functionalities, integrating closely with Firebase Authentication for secure user management.

## Constructors
MyLoginScreen({<br>
  required this.firebaseAuth,<br>
  required this.screenTitle,<br>
  required this.screenSubTitle,<br>
  required this.screenBackgroundImage,<br>
  required this.showRememberMe,<br>
  required this.onLogin,<br>
  required this.onRegister,<br>
  super.key,<br>
})<br>
### firebaseAuth:
An instance of FirebaseAuth for handling authentication tasks.

### screenTitle:
The main title displayed on the login screen.<br>

### screenSubTitle:
A subtitle providing additional information or context.<br>

### screenBackgroundImage:
The path to an image file used as the background for the login screen.<br>

### showRememberMe:
A boolean indicating whether the "Remember Me" checkbox should be displayed.<br>

### onLogin:
Callback function executed upon successful login.<br>

### onRegister:
Callback function to navigate to the registration screen.<br>

### rememberMeCheckBox:
Tracks the state of the "Remember Me" checkbox.<br>

### emailController, passwordController:
TextEditingController instances for managing user input in email and password fields.<br>

# Methods
### _onLogin()

Handles the login process by validating user input and attempting to authenticate with Firebase. On successful authentication, it checks for email verification and proceeds with the provided onLogin callback. Errors during the login process are handled and displayed to the user through dialogues.

### _onRegister()

Navigates to the MyRegisterScreen, facilitating user registration. It passes necessary data including screen titles and FirebaseAuth instance to the registration screen.

### _onForgotPassword()

Sends a password reset email to the provided address. Utilizes Firebase's sendPasswordResetEmail method and provides user feedback through dialogues.

### _onRememberMe()

Updates the state to reflect changes in the "Remember Me" checkbox.

## Lifecycle Methods
### initState():
Initializes the state of the widget.<br>

### dispose():
Disposes of the TextEditingController instances to free up resources.<br>

# UI Build Method
The build() method constructs the UI of the login screen, incorporating a background image, form fields for email and password, a "Remember Me" checkbox, and buttons for login, registration, and password reset. The UI elements are styled according to the app's design guidelines, ensuring a cohesive and user-friendly experience.

## Usage
To use MyLoginScreen, instantiate it with the required parameters, including a Firebase Authentication instance and callback functions for handling login and registration. It can be integrated into a Flutter app's navigation flow as the initial or login screen, providing users with a secure and efficient way to access their accounts.

## Note
This class utilizes Firebase Authentication for user management, requiring proper setup and configuration of Firebase within the Flutter project. Ensure that the Firebase project is correctly initialized and that the required dependencies are included in the project's pubspec.yaml file.

# MyRegisterScreen Class Documentation

## Overview
MyRegisterScreen is a StatefulWidget in a Flutter application that provides a user interface for registering new users. It includes form fields for user information such as first name, last name, email, password, company, phone number, and country. The class also handles user registration logic, including input validation and communication with Firebase Authentication for user registration and email verification.

## Constructors
MyRegisterScreen({Key? key, required String screenTitle, required String screenSubTitle, required String screenBackgroundImage, required FirebaseAuth firebaseAuth, required Function onRegister}): Constructs a MyRegisterScreen widget.

## Parameters
screenTitle: The title displayed at the top of the registration screen.
screenSubTitle: A subtitle displayed under the main title.
screenBackgroundImage: The path to the background image for the registration screen.
firebaseAuth: An instance of FirebaseAuth used for registering the user.
onRegister: A callback function that's called after successful registration. It passes user information back to the caller.

## Properties
_firstNameController, _lastNameController, _emailController, _passwordController, _passwordVerificationController, _phoneNumberController, _companyController:<br> TextEditingController instances for handling input in form fields.<br>
countryValue:<br> A string that holds the currently selected country from the country selector dropdown.<br>
errorTextMap:<br> A map holding error messages for each input field, facilitating validation feedback.<br>

## Methods
_onCancel():<br> Navigates back to the previous screen without performing any action.<br>
_onSignUpToFirebase({required String email, required String password}):<br> Asynchronously signs up the user to Firebase with the provided email and password. Returns an error message if the registration fails.<br>
_onRegister(...):<br> Validates the input fields and, if valid, attempts to register the user using Firebase Authentication. Shows dialogues based on the outcome (success or failure).<br>

# Widgets
build(BuildContext context):<br> Builds the registration screen UI including form fields for user input, a 'Register' button to submit the form, and a 'Cancel' button to return to the previous screen.

## Usage
To use MyRegisterScreen, navigate to it from any part of your Flutter app where user registration is required. Ensure to pass all required parameters including screenTitle, screenSubTitle, screenBackgroundImage, firebaseAuth, and onRegister callback function.

## Note
This class utilizes Firebase Authentication for user registration and requires proper setup of Firebase in your Flutter project, including adding Firebase SDK dependencies and configuring your Firebase project.