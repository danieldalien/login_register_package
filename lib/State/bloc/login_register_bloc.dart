import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:td_login_register/Enum/app_state.dart';
import 'package:td_login_register/Model/error_model.dart';
import 'package:td_login_register/Model/user_login_formular_model.dart';
import 'package:td_login_register/Model/user_register_formular_model.dart';
import 'package:td_login_register/Service/auth_exception_handler.dart';
import 'package:td_login_register/Service/auth_service.dart';
import 'package:td_login_register/Utility/my_secure_storage.dart';
import 'package:td_login_register/Core/error_list.dart';

part 'login_register_event.dart';
part 'login_register_state.dart';

class LoginRegisterBloc extends Bloc<LoginRegisterEvent, LoginRegisterState> {
  final MySecureStorage _mySecureStorage = MySecureStorage();
  final AuthService _authService = AuthService();
  late final FirebaseAuth _auth;

  LoginRegisterBloc() : super(LoginRegisterState()) {
    on<InitializeEvent>(_onInitialize);
    on<RememberEvent>(_onRemember);
    on<ForgotPasswordEvent>(_onForgotPassword);
    on<RegisterEvent>(_onRegister);
    on<GoogleSignInEvent>(_onGoogleSignIn);
    on<EmailPasswordSignInEvent>(_onEmailPasswordSignIn);
    on<SendVerificationEmailEvent>(_onSendVerificationEmail);
    on<OnResetStateEvent>(_onResetState);
  }

  ///
  void _onInitialize(
      InitializeEvent event, Emitter<LoginRegisterState> emit) async {
    _auth = event.auth;
    // Check if user selected remember me
    final bool remember = await _mySecureStorage.getRememberMe();
    UserLoginFormularModel userLoginFormularModel =
        UserLoginFormularModel.empty().copyWith(rememberMe: remember);

    if (remember) {
      final String email = await _mySecureStorage.getUserMail();
      final String password = await _mySecureStorage.getPassword();

      userLoginFormularModel = userLoginFormularModel.copyWith(
        email: email,
        password: password,
      );
    }

    emit(state.copyWith(
      appState: AppState.idle,
      stateTrigger: !state.stateTrigger,
      userLoginFormularModel: userLoginFormularModel,
    ));
  }

  ///
  void _onRemember(
      RememberEvent event, Emitter<LoginRegisterState> emit) async {
    bool rememberMe = state.userLoginFormularModel.rememberMe;
    rememberMe = !rememberMe;
    await _mySecureStorage.setRememberMe(rememberMe);
    UserLoginFormularModel userLoginFormularModel =
        state.userLoginFormularModel.copyWith(
      rememberMe: rememberMe,
    );
    emit(state.copyWith(userLoginFormularModel: userLoginFormularModel));
  }

  ///
  void _onForgotPassword(
      ForgotPasswordEvent event, Emitter<LoginRegisterState> emit) {
    if (event.email.isEmpty) {
      emit(state.copyWith(
        errorMessage: ErrorList.getErrorMessage('2'),
        appState: AppState.error,
      ));
      return;
    }
    // Send password reset email
    try {
      _auth.sendPasswordResetEmail(email: event.email);
      emit(state.copyWith(
        errorMessage: ErrorList.getErrorMessage('8'),
        appState: AppState.info,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: ErrorMessageModel.uniqueError(
          'Error Reset Password',
          e.toString(),
        ),
        appState: AppState.error,
      ));
    }
  }

  ///
  void _onRegister(RegisterEvent event, Emitter<LoginRegisterState> emit) {
    /// Validation was done in the UI, so we can assume that the data is valid

    // Sign up to Firebase
    try {
      _authService.registerWithEmailAndPassword(
        event.userRegisterFormularModel.email,
        event.userRegisterFormularModel.password,
      );
      emit(state.copyWith(
        appState: AppState.registerSuccess,
        userRegisterFormularModel: event.userRegisterFormularModel,
        userLoginFormularModel: UserLoginFormularModel(
          email: event.userRegisterFormularModel.email,
          password: event.userRegisterFormularModel.password,
          rememberMe: false,
        ),
        errorMessage: ErrorList.getErrorMessage('4'),
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: ErrorMessageModel.uniqueError(
          'Error Register',
          e.toString(),
        ),
        appState: AppState.error,
      ));
    }
  }

  ///
  void _onGoogleSignIn(
      GoogleSignInEvent event, Emitter<LoginRegisterState> emit) async {
    try {
      UserCredential? credential;
      if (event.isWeb) {
        GoogleAuthProvider googleProvider = GoogleAuthProvider();
        credential =
            await FirebaseAuth.instance.signInWithPopup(googleProvider);
      } else {
        credential = await _authService.signInWithGoogle();
      }

      if (credential != null) {
        bool isNewUser = credential.additionalUserInfo!.isNewUser;
        if (isNewUser) {
          UserRegisterFormularModel userRegisterFormularModel =
              UserRegisterFormularModel(
            email: credential.user!.email!,
            password: '',
            confirmPassword: '',
            firstName:
                credential.additionalUserInfo!.profile?['given_name'] ?? '',
            lastName:
                credential.additionalUserInfo!.profile?['family_name'] ?? '',
            company: '',
            country: '',
            phoneNumber: '',
          );
          emit(state.copyWith(
            appState: AppState.registerSuccess,
            userRegisterFormularModel: userRegisterFormularModel,
            errorMessage: ErrorMessageModel.empty(),
          ));
        } else {
          emit(state.copyWith(
            appState: AppState.loginSuccess,
            userLoginFormularModel: UserLoginFormularModel.empty().copyWith(
              email: credential.user!.email!,
            ),
          ));
        }
      }
    } catch (e) {
      ErrorMessageModel error = AuthExceptionHandler.generateExceptionMessage(
        AuthExceptionHandler.handleException(
          FirebaseAuthException(
            code: 'GOOGLE_SIGN_IN_FAILED',
          ),
        ),
      );
      emit(state.copyWith(
        errorMessage: error,
        appState: AppState.error,
      ));
    }
  }

  ///
  void _onEmailPasswordSignIn(
      EmailPasswordSignInEvent event, Emitter<LoginRegisterState> emit) async {
    String email = event.email.trim().toLowerCase();
    String password = event.password;
    try {
      UserCredential credential =
          await _authService.signInWithEmailAndPassword(email, password);
      bool testFlag = false;
      if (credential.user != null) {
        if (!credential.user!.emailVerified && testFlag) {
          emit(state.copyWith(
            errorMessage: ErrorList.getErrorMessage('1'),
            appState: AppState.error,
          ));
        } else {
          ErrorMessageModel? errorMessage = await _storeUserToSecureStorage(
            email: email,
            password: password,
            rememberMe: state.userLoginFormularModel.rememberMe,
          );
          if (errorMessage != null) {
            emit(state.copyWith(
              errorMessage: errorMessage,
              appState: AppState.error,
            ));
          } else {
            emit(state.copyWith(
              appState: AppState.loginSuccess,
              userLoginFormularModel: UserLoginFormularModel.empty().copyWith(
                email: email,
              ),
            ));
          }
        }
      }
    } catch (e) {
      if (e is FirebaseAuthException) {
        ErrorMessageModel error = AuthExceptionHandler.generateExceptionMessage(
          AuthExceptionHandler.handleException(e),
        );
        emit(state.copyWith(
          errorMessage: error,
          appState: AppState.error,
        ));
      } else {
        emit(state.copyWith(
          errorMessage: ErrorMessageModel.uniqueError(
            'Error Sign In',
            e.toString(),
          ),
          appState: AppState.error,
        ));
      }
    }
  }

  void _onSendVerificationEmail(SendVerificationEmailEvent event,
      Emitter<LoginRegisterState> emit) async {
    try {
      await _authService.sendEmailVerification();
    } catch (e) {
      emit(state.copyWith(
        errorMessage: ErrorMessageModel.uniqueError(
          'Error Send Verification Email',
          e.toString(),
        ),
        appState: AppState.error,
      ));
    }
  }

  ///
  Future<ErrorMessageModel?> _storeUserToSecureStorage({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    if (rememberMe == false) {
      _mySecureStorage.deleteAll();

      return null;
    }

    final String oldMail = await _mySecureStorage.getUserMail();
    final String oldPassword = await _mySecureStorage.getPassword();
    final bool oldRememberMe = await _mySecureStorage.getRememberMe();

    if (oldMail == email &&
        oldPassword == password &&
        oldRememberMe == rememberMe) {
      return null;
    }
    bool setUserData = await _mySecureStorage.storeUserToSecureStorage(
      userMail: email,
      password: password,
      rememberMe: rememberMe,
    );

    if (setUserData) {
      return null;
    } else {
      return ErrorMessageModel.uniqueError(
        'Error storing user data',
        'Error storing user data',
      );
    }
  }

  ///
  void _onResetState(
      OnResetStateEvent event, Emitter<LoginRegisterState> emit) {
    emit(state.copyWith(
      appState: AppState.idle,
      errorMessage: ErrorMessageModel.empty(),
    ));
  }
}
