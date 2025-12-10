import 'package:crud/features/controller/login_controller.dart';
import 'package:crud/features/model/login_model.dart';
import 'package:crud/features/screen/singup_screen.dart';
import 'package:crud/features/widget/center_circular_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  bool onProgress = false;
  Logger logger = Logger();
  final _formKey = GlobalKey<FormState>();
  // Put the controller only once (correct way)
  final LoginController _loginController = Get.find<LoginController>();
  final TextEditingController loginIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Email / Login ID
              TextFormField(
                controller: loginIdController,
                decoration: const InputDecoration(
                  labelText: "Email or Login ID",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter email or login ID" : null,
              ),

              const SizedBox(height: 16),

              // Password
              TextFormField(
                controller: passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter your password" : null,
              ),

              const SizedBox(height: 24),

              // Login Button
              // SizedBox(
              //   width: double.infinity,
              //   child: GetBuilder<LoginController>(
              //     builder: (controller) {
              //       return Visibility(
              //         visible: onProgress == false,
              //         replacement: CircularProgressIndicator(),
              //         child: ElevatedButton(
              //           onPressed: _onTapLoginButton,
              //           child: const Text("Login"),
              //         ),
              //       );
              //     },
              //   ),
              // ),
              GetBuilder<LoginController>(
                builder: (controller) {
                  return Visibility(
                    visible: controller.inProgress == false,
                    replacement: CenterCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: _onTapLoginButton,
                      child: Text("Log in"),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Forgot Password
              GestureDetector(
                onTap: () {},
                child: const Text(
                  "Forgot Password?",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Navigate to Create Account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Create Account",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onTapLoginButton() async {
    //Navigator.pushNamed(context, SignUpScreen.name);
    if (_formKey.currentState!.validate()) {
      LoginModel model = LoginModel(
        email: loginIdController.text.trim(),
        password: passwordController.text,
      );

      final bool isSuccess = await _loginController.logIn(model);
      if (isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Lon in successfull"),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Lon in cancel"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    loginIdController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
