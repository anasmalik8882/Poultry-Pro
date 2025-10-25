import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/utils/utils.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  RxBool obscureText = true.obs;
  RxBool loading = false.obs;
  RxBool passwordValidator = false.obs;
  RxBool emailValidator = false.obs;
  RxBool nameValidator = false.obs;

  RxBool isEmployee = true.obs;

  RxList<String> options = ['Employee', 'Manager/Owner'].obs;
  RxString radioOption = 'Employee'.obs;

  obscureToggle() {
    obscureText.value = !obscureText.value;
  }

  updateLoading(value) {
    loading.value = value;
  }

  toastMessage(messag, color) {
    Utils().toastMessage(messag, color: color);
  }

  updateNameValidator(value) {
    nameValidator.value = value;
  }

  updateEmailValidator(value) {
    emailValidator.value = value;
  }

  updatePasswordValidator(value) {
    passwordValidator.value = value;
  }

  userRole(value) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setBool('isEmployee', value);
    isEmployee.value = value;
  }

  getUserRole() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    isEmployee.value = preferences.getBool('isEmployee') ?? false;
  }
}
