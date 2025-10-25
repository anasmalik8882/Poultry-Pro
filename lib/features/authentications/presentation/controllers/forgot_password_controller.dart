import '../../../../core/utils/utils.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  RxBool loading = false.obs;
  RxBool emailValidator = false.obs;

  updateLoading(value) {
    loading.value = value;
  }

  toastMessage(messag, color) {
    Utils().toastMessage(messag, color: color);
  }

  updateEmailValidator(value) {
    emailValidator.value = value;
  }
}
