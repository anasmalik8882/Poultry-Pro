import '../../../../core/utils/utils.dart';
import 'package:get/get.dart';

class SignInController extends GetxController {
  RxBool obscureText = true.obs;
  RxBool loading = false.obs;
  RxBool passwordValidator = false.obs;
  RxBool emailValidator = false.obs;
  RxBool nameValidator = false.obs;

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
}
