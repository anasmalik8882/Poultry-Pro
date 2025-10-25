import 'package:get/get.dart';

class RatingController extends GetxController {
  RxDouble rating = 1.0.obs;

  updateRating(userRating) {
    rating.value = userRating;
  }
}
