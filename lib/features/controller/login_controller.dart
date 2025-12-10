import 'package:crud/features/model/login_model.dart';
import 'package:crud/service/api_path.dart';
import 'package:crud/service/network/network_client.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  //Loading state
  bool _inProgress = false;
  //Error state
  String? _errorMessage;

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  //Data model expose
  Future<bool> logIn(LoginModel model) async {
    bool isSuccess = false;
    _inProgress = true;
    update();
    final NetworkResponse response = await Get.find<NetworkClient>()
        .postRequest(ApiPath.signInUrl, body: model.toJson());
    if (response.isSuccess) {
      // await Get.find<AuthController>().saveUserData(
      //   response.responseData!['data']['token'],
      //   UserDataModel.fromJson(response.responseData!['data']['user']),
      // );
      // Save user data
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
