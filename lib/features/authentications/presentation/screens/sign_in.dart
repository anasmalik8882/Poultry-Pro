import '../../../static_info/presentation/layouts/bottom_nav_layout.dart';
import '../../../static_info/presentation/widgets/custom_textbox.dart';
import '../../../static_info/presentation/widgets/round_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/page_transition.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../controllers/sign_in_controller.dart';
import '../controllers/sign_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'forgot_password.dart';
import 'sign_up.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    final SignInController signInController = Get.put(SignInController());

    final SignUpController setkrole = Get.put(SignUpController());

    final TextEditingController emailController = TextEditingController();

    final TextEditingController passController = TextEditingController();

    final FirebaseAuth auth = FirebaseAuth.instance;

    // Initializing role of user
    Future fetchProfileName() async {
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(emailController.text)
          .get()
          .then((value) {
        if (value.exists) {
          setkrole.userRole(value['isEmployee']);
        }
      });
    }

    signin() {
      signInController.updateLoading(true);
      auth
          .signInWithEmailAndPassword(
              email: emailController.text.toString(),
              password: passController.text.toString())
          .then((value) {
        fetchProfileName();
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const BottomNavLayout()));

        signInController.updateLoading(false);
        signInController.toastMessage('Log In Successfully.', Colors.green);
      }).onError((error, stackTrace) {
        signInController.updateLoading(false);

        if (error is FirebaseAuthException) {
          String friendlyMessage = getFriendlyErrorMessage(error.code);
          signInController.toastMessage(friendlyMessage, Colors.red);
        } else {
          signInController.toastMessage(
              'An unexpected error occurred. Please try again.', Colors.red);
        }
      });
    }

    return SafeArea(
      child: Scaffold(
          appBar: AppBar(title: const Text('Log In')),
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: ListView(
              children: [
                const SizedBox(height: 50),
                Obx(() {
                  return CustomTextBox(
                      hint: 'Email',
                      controller: emailController,
                      errorText: "Email can't be Empty",
                      type: TextInputType.emailAddress,
                      prefixIcon: Icons.email,
                      isPrefix: true,
                      validate: signInController.emailValidator.value);
                }),
                const SizedBox(height: 20),
                Obx(() {
                  return CustomTextBox(
                      hint: 'Password',
                      controller: passController,
                      errorText: "Password can't be Empty",
                      type: TextInputType.text,
                      isPrefix: true,
                      isSuffix: true,
                      validate: signInController.passwordValidator.value,
                      prefixIcon: Icons.password,
                      obscureText: signInController.obscureText.value,
                      suffixButton: IconButton(
                          icon: Icon(signInController.obscureText.value == true
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () {
                            signInController.obscureToggle();
                          }));
                }),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Don't have an Account"),
                        TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                  context,
                                  PageTransition(
                                      duration:
                                          const Duration(milliseconds: 600),
                                      reverseDuration:
                                          const Duration(milliseconds: 600),
                                      alignment: Alignment.bottomCenter,
                                      child: const SignUp()));
                            },
                            child: const Text('Sign Up'))
                      ]),
                ),
                const SizedBox(height: 20),
                Obx(() {
                  return RoundButton(
                      loading: signInController.loading.value,
                      text: 'Log In',
                      onPressed: () {
                        if (emailController.text.isEmpty ||
                            passController.text.isEmpty) {
                          signInController.updateEmailValidator(
                              emailController.text.isEmpty);
                          signInController.updatePasswordValidator(
                              passController.text.isEmpty);
                        } else {
                          signin();
                        }
                      });
                }),
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ForgotPassword()));
                      },
                      child: const Text('Forgot Password')),
                )
              ],
            ),
          )),
    );
  }

  String getFriendlyErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return 'No account found with this email. Please register first.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-credential':
        return 'Incorrect email or password. Please try again.';
      case 'invalid-email':
        return 'The email address is not valid. Please check and try again.';
      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Please check your internet connection and try again.';
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }
}
