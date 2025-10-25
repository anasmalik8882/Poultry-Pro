import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../helper/helper.dart';
import '../utils/utils.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailController = TextEditingController();
  final auth = FirebaseAuth.instance;
  bool emailValidator = false;
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: const Text('Forgot Password'),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              textBox('Email', emailController,
                  errorText: "Email can't be Empty",
                  type: TextInputType.emailAddress,
                  prefixIcon: Icons.email,
                  isPrefix: true,
                  validate: emailValidator),
                  const SizedBox(
                    height: 10,
                  ),
              roundButton(loading: loading, 'Reset Password', () {
                setState(() {
                  emailValidator = emailController.text.isEmpty;
                });
                loading = true;
                auth
                    .sendPasswordResetEmail(
                        email: emailController.text.toString())
                    .then((value) {
                  setState(() {
                    loading = false;
                  Utils().toastMessage(
                      'Email sent succesfully! Please check your Email',
                      color: Colors.green);
                  });
                }).onError((error, stackTrace) {
                  setState(() {
                    loading = false;
                  Utils().toastMessage(error);
                  });
                });
              }),
            ],
          )),
    );
  }
}
