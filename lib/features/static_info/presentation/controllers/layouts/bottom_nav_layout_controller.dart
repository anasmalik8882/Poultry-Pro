import '../../../../authentications/presentation/controllers/sign_up_controller.dart';
import '../../../../expense_management/presentation/screens/expense_screen.dart';
import '../../../../flock_management/presentation/screens/flock_screen.dart';
import '../../../../flock_management/presentation/screens/shared_tasks.dart';
import '../../../../chat_bot/presentation/screens/chat_screen.dart';
import '../../screens/profile/profile.dart';
import '../../screens/home/home.dart';
import 'package:get/get.dart';

final SignUpController checkrole = Get.put(SignUpController());
class BottomNavLayoutController extends GetxController {
  
  RxInt index = 2.obs;

  var screens = [
    const ChatScreen(), //const SharedTasks(),
    checkrole.isEmployee.value ? const SharedTasks() : const FlockScreen(),
    const Home(),
    const ExpenseScreen(),
    const Setting()
  ];
}
