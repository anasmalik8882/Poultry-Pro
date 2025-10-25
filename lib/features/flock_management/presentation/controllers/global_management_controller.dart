import 'package:get/get.dart';

class GlobalManagementController extends GetxController {
  RxInt buttonIndex = 0.obs;
  RxBool descriptionValidate = false.obs,
      titleValidate = false.obs,
      emailValidate = false.obs,
      phoneValidate = false.obs;

  Rx<DateTime> selectedDateTime = DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
          DateTime.now().hour,
          DateTime.now().minute)
      .obs;

  deadline() {
    return '${selectedDateTime.value.day}/${selectedDateTime.value.month}/${selectedDateTime.value.year} - ${selectedDateTime.value.hour}:${selectedDateTime.value.minute}';
  }

  memberValidator(title, email, phone, description) {
    titleValidate.value = title;
    emailValidate.value = email;
    phoneValidate.value = phone;
    descriptionValidate.value = description;
  }

  taskValidator(title, description) {
    titleValidate.value = title;
    descriptionValidate.value = description;
  }

  setButtonIndex(index) {
    buttonIndex.value = index;
  }
}
