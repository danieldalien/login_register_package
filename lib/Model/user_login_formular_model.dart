class UserLoginFormularModel {
  String email;
  String password;
  bool rememberMe;

  UserLoginFormularModel(
      {required this.email, required this.password, required this.rememberMe});

  ///
  factory UserLoginFormularModel.fromJson(Map<String, dynamic> json) {
    return UserLoginFormularModel(
      email: json['email'],
      password: json['password'],
      rememberMe: json['rememberMe'],
    );
  }

  ///
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }

  ///
  factory UserLoginFormularModel.empty() {
    return UserLoginFormularModel(email: '', password: '', rememberMe: false);
  }

  ///
  UserLoginFormularModel copyWith(
      {String? email, String? password, bool? rememberMe}) {
    return UserLoginFormularModel(
      email: email ?? this.email,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}
