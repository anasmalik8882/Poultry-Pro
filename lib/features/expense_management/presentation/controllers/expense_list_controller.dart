import 'package:get/get.dart';

class ExpenseListController extends GetxController {

  RxBool itemValidate = false.obs;
  RxBool paymentValidate = false.obs;
  RxBool descriptionValidate = false.obs;


  textboxValidator(item, payment, description) {
    itemValidate.value = item;
    paymentValidate.value = payment;
    descriptionValidate.value = description;
  }
}
