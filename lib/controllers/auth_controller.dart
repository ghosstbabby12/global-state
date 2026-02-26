import 'package:get/get.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  var user = Rxn<UserModel>();
  var isLogged = false.obs;

  void login(String name, String email) {
    user.value = UserModel(name: name, email: email);
    isLogged.value = true;
  }

  void logout() {
    user.value = null;
    isLogged.value = false;
  }
}
