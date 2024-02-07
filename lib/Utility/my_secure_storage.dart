import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A wrapper class around FlutterSecureStorage to manage secure storage operations
/// for storing user credentials and preferences securely on the device.
class MySecureStorage {
  // Instance of FlutterSecureStorage
  final _storage = const FlutterSecureStorage();

  // Keys used for storing values in secure storage
  final String _keyUserMail = 'userMail';
  final String _keyPassWord = 'password';
  final String _keyRememberMe = 'rememberMe';

  /// Returns IOSOptions with default values.
  /// Adjust these options as needed for iOS platform-specific configurations.
  IOSOptions _getIOSOptions() => const IOSOptions();

  /// Returns AndroidOptions with encryptedSharedPreferences enabled.
  /// This enhances security on Android by encrypting the shared preferences.
  AndroidOptions _getAndroidOptions() => const AndroidOptions(
        encryptedSharedPreferences: true,
      );

  /// Stores user email, password, and the rememberMe preference in secure storage.
  /// Each piece of data is stored using its respective key.
  Future<bool> storeUserToSecureStorage({
    required String userMail, 
    required String password, 
    required bool rememberMe,
  }) async {
    bool resMail = await setUserMail(userMail) == 1 ? true : false;
    bool resPassword = await setPassword(password) == 1 ? true : false;
    bool resRememberMe = await setRememberMe(rememberMe) == 1 ? true : false;
    return resMail && resPassword && resRememberMe;
  }

  /// Stores the user's email in secure storage.
  Future<int> setUserMail(String userMail) async {
    try {
      await _storage.write(key: _keyUserMail, value: userMail);
      return 1;
    } catch (e) {
      return 0;
    }
    
  }

  /// Stores the user's rememberMe preference in secure storage.
  Future<int> setRememberMe(bool rememberMe) async {
    try {
      await _storage.write(key: _keyRememberMe, value: rememberMe.toString());
      return 1;
    } catch (e) {
      return 0;
    }
  }

  /// Retrieves the user's rememberMe preference from secure storage.
  /// Returns true if the value is 'true', false otherwise.
  Future<bool> getRememberMe() async {
    String? rememberMe = await _storage.read(key: _keyRememberMe);
    return rememberMe == 'true';
  }

  /// Retrieves the user's email from secure storage.
  Future<String> getUserMail() async {
    return await _storage.read(key: _keyUserMail)??'';
  }

  /// Stores the user's password in secure storage.
  Future<int> setPassword(String password) async {
    try {
      await _storage.write(key: _keyPassWord, value: password);
      return 1;
    } catch (e) {
      return 0;
    }
  }

  /// Retrieves the user's password from secure storage.
  Future<String> getPassword() async {
    return await _storage.read(key: _keyPassWord)??'';
  }

  /// Reads all values stored in secure storage.
  /// Returns a list of values without their keys.
  Future<List<String>> readAll() async {
    final all = await _storage.readAll(
      iOptions: _getIOSOptions(),
      aOptions: _getAndroidOptions(),
    );
    return all.values.toList();
  }

  /// Deletes all values stored in secure storage.
  Future<void> deleteAll() async {
    await _storage.deleteAll(
      iOptions: _getIOSOptions(),
      aOptions: _getAndroidOptions(),
    );
  }

  /// Adds a new item to secure storage with the provided key and value.
  /// Custom platform-specific options can be applied.
  Future<void> addNewItem({
    required String key, 
    required String value,
  }) async {
    await _storage.write(
      key: key,
      value: value,
      iOptions: _getIOSOptions(),
      aOptions: _getAndroidOptions(),
    );
  }
}
