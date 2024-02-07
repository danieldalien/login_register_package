import 'package:firebase_auth/firebase_auth.dart';

enum AuthError {
  invalidEmail,
  emailNotVerified,
  userNotFound,
  wrongPassword,
  userDisabled,
  tooManyRequests,
  operationNotAllowed,
  emailAlreadyInUse,
  weakPassword,

  unknown,
}

class MyFirebaseAuth {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Login with email and password
  Future<Map<bool, dynamic>> logIn(
      {required String email, required String password}) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      // Check if user is verified
      if (user != null && user.emailVerified) {
        return {true: ''};
      } else {
        return {false: AuthError.emailNotVerified};
      }
    } catch (error) {
      if (error is FirebaseAuthException) {
        // Check if error is of type FirebaseAuthException
        if (error.code == "wrong-password") {
          return {false: AuthError.wrongPassword};
        } else if (error.code == "user-not-found") {
          return {false: AuthError.userNotFound};
        } else if (error.code == "user-disabled") {
          return {false: AuthError.userDisabled};
        } else if (error.code == "too-many-requests") {
          return {false: AuthError.tooManyRequests};
        } else if (error.code == "invalid-email") {
          return {false: AuthError.invalidEmail};
        } else {
          return {false: AuthError.unknown};
        }
      }
      // Handle other types of exceptions/errors if needed
      return {false: AuthError.unknown};
    }
  }

  /// Register with email and password
  Future<Map<bool, dynamic>> signUp(
      {required String email, required String password}) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      // Send email verification when user was sussesfully created
      if (user != null) {
        await user.sendEmailVerification();
      }
      return {true: ''};
    } catch (error) {
      if (error is FirebaseAuthException) {
        if (error.code == "email-already-in-use") {
          return {false: AuthError.emailAlreadyInUse};
        } else if (error.code == "weak-password") {
          return {false: AuthError.weakPassword};
        } else if (error.code == "invalid-email") {
          return {false: AuthError.invalidEmail};
        } else if (error.code == "operation-not-allowed") {
          return {false: AuthError.operationNotAllowed};
        } else {
          return {false: AuthError.unknown};
        }
      }
      return {false: AuthError.unknown};
      // Handle errors accordingly
    }
  }

  User? get currentUser => _auth.currentUser;

  /// Reset password
  Future<Map<bool, String>> resetPassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return {true: ''};
    } catch (error) {
      return {false: error.toString()};
      // Handle errors accordingly
    }
  }

  /// Check if email is verified
  Future<bool> isEmailVerified() async {
    User? user = _auth.currentUser;
    await user?.reload(); // Reload user data to get the latest
    user = _auth.currentUser; // Re-assign user after reload

    return user?.emailVerified ?? false;
  }

  /// Send email verification
  Future<void> sendEmailVerification() async {
    User? user = _auth.currentUser;
    await user?.sendEmailVerification();
  }

  /// Stream of Firebase User
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Signs out current user
  Future<bool> signOutUser() async {
    try {
      await _auth.signOut();
      return true;
    } catch (error) {
      return false;
    }
  }
}
