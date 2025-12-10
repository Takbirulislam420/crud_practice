class SignupModel {
  String fullName;
  String email;
  String phone;
  String password;
  String confirmPassword;

  SignupModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "email": email,
      "phone": phone,
      "password": password,
      "confirm_password": confirmPassword,
    };
  }

  // Optional: From JSON (if API returns same fields)
  factory SignupModel.fromJson(Map<String, dynamic> json) {
    return SignupModel(
      fullName: json["full_name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      password: json["password"] ?? "",
      confirmPassword: json["confirm_password"] ?? "",
    );
  }
}
