class LoginModel {
  String email;
  String password;

  LoginModel({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {"login_id": email, "password": password};
  }
}
