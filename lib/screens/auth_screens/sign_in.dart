import 'package:firebase_auth/firebase_auth.dart';
import '../page_transitions/page_transition.dart';
import 'package:flutter/material.dart';
import '../helper/helper.dart';
import '../utils/utils.dart';
import '../home.dart';
import 'forgot_password.dart';
import 'sign_up.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool passwordValidator = false;
  bool emailValidator = false;
  bool obscureText = true;
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: const Text('Log In'),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: ListView(
              children: [
                const SizedBox(height: 50),
                textBox('Email', emailController,
                    errorText: "Email can't be Empty",
                    type: TextInputType.emailAddress,
                    prefixIcon: Icons.email,
                    isPrefix: true,
                    validate: emailValidator),
                const SizedBox(height: 20),
                textBox('Password', passController,
                    errorText: "Password can't be Empty",
                    type: TextInputType.text,
                    isPrefix: true,
                    isSuffix: true,
                    validate: passwordValidator,
                    prefixIcon: Icons.password,
                    obscureText: obscureText,
                    suffixButton: IconButton(
                        icon: Icon(obscureText == true
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            obscureText = !obscureText;
                          });
                        })),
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
                roundButton(loading: loading, 'Log In', () {
                  setState(() {
                    emailValidator = emailController.text.isEmpty;
                    passwordValidator = passController.text.isEmpty;
                  });
                  signin();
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

  signin() {
    setState(() {
      loading = true;
    });
    _auth
        .signInWithEmailAndPassword(
            email: emailController.text.toString(),
            password: passController.text.toString())
        .then((value) => {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => const Home())),
              setState(() {
                loading = false;
                Utils().toastMessage('Log In Successfully.', color: Colors.green);
              })
            })
        .onError((error, stackTrace) => {
              Utils().toastMessage(error.toString()),
              setState(() {
                loading = false;
              })
            });
  }
}
