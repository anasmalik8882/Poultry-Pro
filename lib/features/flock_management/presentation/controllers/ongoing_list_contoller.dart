import 'package:get/get.dart';

class OngoingListController extends GetxController {
  RxBool phoneValidate = false.obs;
  RxBool titleValidate = false.obs;
  RxBool emailValidate = false.obs;
  RxBool descriptionValidate = false.obs;

  Rx<DateTime> selectedDateTime = DateTime.now().obs;

  deadline() {
    return '${selectedDateTime.value.day}/${selectedDateTime.value.month}/${selectedDateTime.value.year} - ${selectedDateTime.value.hour}:${selectedDateTime.value.minute}';
  }

  memberVAlidator(title, email, phone, description) {
    titleValidate.value = title;
    emailValidate.value = email;
    phoneValidate.value = phone;
    descriptionValidate.value = description;
  }

  textboxValidator(title, description) {
    titleValidate.value = title;
    descriptionValidate.value = description;
  }
}
