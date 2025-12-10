import 'package:crud/features/model/signup_model.dart';
import 'package:crud/service/api_path.dart';
import 'package:crud/service/network/network_client.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  //Loading state
  bool _inProgress = false;
  //Error state
  String? _errorMessage;
  late String _message;

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  String get message => _message;
  //Data model expose
  Future<bool> signUp(SignupModel model) async {
    bool isSuccess = false;
    _inProgress = true;
    update();
    final NetworkResponse response = await Get.find<NetworkClient>()
        .postRequest(ApiPath.signUpUrl, body: model.toJson());
    if (response.isSuccess) {
      _errorMessage = null;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage!;
    }
    _inProgress = false;
    update();
    return isSuccess;
  }
}
