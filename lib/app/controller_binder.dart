import 'package:crud/features/controller/login_controller.dart';
import 'package:crud/features/controller/signup_controller.dart';
import 'package:crud/service/network/network_client.dart';
import 'package:get/get.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkClient());
    Get.put(SignupController());
    Get.put(LoginController());
  }
}
