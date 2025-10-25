import '../../../static_info/presentation/controllers/profile/profile_controller.dart';
import '../../../static_info/presentation/layouts/bottom_nav_layout.dart';
import '../../../static_info/presentation/widgets/custom_textbox.dart';
import '../../../static_info/presentation/widgets/round_button.dart';
import '../../../../core/utils/page_transition.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../controllers/sign_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'sign_in.dart';
import 'dart:io';

final ProfileController profileController = Get.put(ProfileController());

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpController signUpController = Get.put(SignUpController());

    final TextEditingController emailController = TextEditingController();

    final TextEditingController nameController = TextEditingController();

    final TextEditingController passController = TextEditingController();

    final FirebaseAuth auth = FirebaseAuth.instance;

    signup() {
      signUpController.updateLoading(true);
      auth
          .createUserWithEmailAndPassword(
              email: emailController.text.toString(),
              password: passController.text.toString())
          .then((value) {
        signUpController.updateLoading(false);
        signUpController.toastMessage(
            'Acoount created successfully.', Colors.green);

        profileController.setUser(
          emailController.text,
            name: nameController.text,
            isEmployee: signUpController.isEmployee.value
        );
        
        profileController.uploadImage(emailController.text,
            isSingUp: true);

        

        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const BottomNavLayout()));
      }).onError((error, stackTrace) {
        signUpController.updateLoading(false);

        if (error is FirebaseAuthException) {
          String friendlyMessage = getFriendlyErrorMessage(error.code);
          signUpController.toastMessage(friendlyMessage, Colors.red);
        } else {
          signUpController.toastMessage(
              'An unexpected error occurred. Please try again.', Colors.red);
        }
      });
    }

    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: const Text('Sign Up'),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  InkWell(
                    borderRadius: BorderRadius.circular(77),
                    onTap: () {
                      profileController.pickImage();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: Obx(() {
                        if (profileController.profileImagePath.isNotEmpty) {
                          return FittedBox(
                              fit: BoxFit.fill,
                              child: CircleAvatar(
                                  radius: 75,
                                  backgroundColor: Colors.grey,
                                  backgroundImage: Image.file(File(
                                          profileController
                                              .profileImagePath.value
                                              .toString()))
                                      .image));
                        } else {
                          return CircleAvatar(
                              radius: 75,
                              backgroundColor: Colors.grey,
                              child: Icon(
                                  size: 100,
                                  Icons.person,
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? Colors.white
                                      : Colors.black54));
                        }
                      }),
                    ),
                  ),
                  const SizedBox(height: 50),
                  Obx(() {
                    return CustomTextBox(
                        hint: 'Name',
                        controller: nameController,
                        errorText: "Name can't be Empty",
                        type: TextInputType.text,
                        prefixIcon: Icons.person,
                        isPrefix: true,
                        validate: signUpController.nameValidator.value);
                  }),
                  const SizedBox(height: 20),
                  Obx(() {
                    return CustomTextBox(
                        hint: 'Email',
                        controller: emailController,
                        errorText: "Email can't be Empty",
                        type: TextInputType.emailAddress,
                        prefixIcon: Icons.email,
                        isPrefix: true,
                        validate: signUpController.emailValidator.value);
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
                        validate: signUpController.passwordValidator.value,
                        prefixIcon: Icons.password,
                        obscureText: signUpController.obscureText.value,
                        suffixButton: IconButton(
                            icon: Icon(
                                signUpController.obscureText.value == true
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                            onPressed: () {
                              signUpController.obscureToggle();
                            }));
                  }),
                  Obx(() {
                    return Row(
                      children: [
                        Radio(
                            value: signUpController.options[0],
                            groupValue: signUpController.radioOption.value,
                            onChanged: (value) {
                              signUpController.radioOption.value =
                                  value.toString();
                              signUpController.userRole(true);
                            }),
                        const Text('Employee', style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 10),
                        Radio(
                            value: signUpController.options[1],
                            groupValue: signUpController.radioOption.value,
                            onChanged: (value) {
                              signUpController.radioOption.value =
                                  value.toString();
                              signUpController.userRole(false);
                            }),
                        const Text('Manager/Owner',
                            style: TextStyle(fontSize: 16))
                      ],
                    );
                  }),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Already have an Account"),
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
                                        child: const SignIn()));
                              },
                              child: const Text('Log In'))
                        ]),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                      width: double.infinity,
                      child: Obx(() {
                        return RoundButton(
                            loading: signUpController.loading.value,
                            text: 'Sign Up',
                            onPressed: () {
                              if (nameController.text.isEmpty ||
                                  emailController.text.isEmpty ||
                                  passController.text.isEmpty) {
                                signUpController.updateNameValidator(
                                    nameController.text.isEmpty);
                                signUpController.updateEmailValidator(
                                    emailController.text.isEmpty);
                                signUpController.updatePasswordValidator(
                                    passController.text.isEmpty);
                              } else {
                                signup();
                              }
                            });
                      })),
                  const SizedBox(height: 20)
                ],
              ),
            ),
          )),
    );
  }

  String getFriendlyErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'email-already-in-use':
        return 'This email is already in use. Please use another email.';
      case 'invalid-email':
        return 'The email address is not valid. Please check and try again.';
      case 'weak-password':
        return 'The password is too weak. Please choose a stronger password.';
      case 'operation-not-allowed':
        return 'Sign-up is currently disabled. Please try again later.';
      case 'network-request-failed':
        return 'Please check your internet connection and try again.';
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }
}
