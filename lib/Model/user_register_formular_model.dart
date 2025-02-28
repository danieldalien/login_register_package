class UserRegisterFormularModel {
  final String firstName;
  final String lastName;
  final String email;
  final String company;
  final String password;
  final String confirmPassword;
  final String country;
  final String phoneNumber;

  ///
  UserRegisterFormularModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.company,
    required this.password,
    required this.confirmPassword,
    required this.country,
    this.phoneNumber = '',
  });

  ///
  factory UserRegisterFormularModel.empty() {
    return UserRegisterFormularModel(
      firstName: '',
      lastName: '',
      email: '',
      company: '',
      password: '',
      confirmPassword: '',
      country: '',
      phoneNumber: '',
    );
  }

  ///
  UserRegisterFormularModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? company,
    String? password,
    String? confirmPassword,
    String? country,
    String? phoneNumber,
  }) {
    return UserRegisterFormularModel(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      company: company ?? this.company,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      country: country ?? this.country,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
