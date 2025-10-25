import '../../../static_info/presentation/widgets/custom_textbox.dart';
import '../../../static_info/presentation/widgets/round_button.dart';
import '../controllers/forgot_password_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final ForgotPasswordController forgotPasswordController =
    Get.put(ForgotPasswordController());

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();

    final auth = FirebaseAuth.instance;

    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: const Text('Forgot Password'),
          ),
          body: ListView(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * .2),
              Obx(() {
                return CustomTextBox(
                    hint: 'Email',
                    controller: emailController,
                    errorText: "Email can't be Empty",
                    type: TextInputType.emailAddress,
                    prefixIcon: Icons.email,
                    isPrefix: true,
                    validate: forgotPasswordController.emailValidator.value);
              }),
              const SizedBox(
                height: 10,
              ),
              Obx(() {
                return RoundButton(
                    loading: forgotPasswordController.loading.value,
                    text: 'Send Email',
                    onPressed: () {
                      if (emailController.text.isEmpty) {
                        forgotPasswordController
                            .updateEmailValidator(emailController.text.isEmpty);
                      } else {
                        forgotPasswordController.updateLoading(true);
                        auth
                            .sendPasswordResetEmail(
                                email: emailController.text.toString())
                            .then((value) {
                          forgotPasswordController.updateLoading(false);

                          forgotPasswordController.toastMessage(
                              'Email sent succesfully! Please check your Email',
                              Colors.green);
                        }).onError((error, stackTrace) {
                          forgotPasswordController.updateLoading(false);

                          if (error is FirebaseAuthException) {
                            String friendlyMessage =
                                getFriendlyErrorMessage(error.code);
                            forgotPasswordController.toastMessage(
                                friendlyMessage, Colors.red);
                          } else {
                            forgotPasswordController.toastMessage(
                              'An unexpected error occurred. Please try again.',
                              Colors.red,
                            );
                          }
                        });
                      }
                    });
              }),
            ],
          )),
    );
  }

  String getFriendlyErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return 'No account found with this email. Please register first.';
      case 'invalid-email':
        return 'The email address is not valid. Please check and try again.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Please check your internet connection and try again.';
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }
}
