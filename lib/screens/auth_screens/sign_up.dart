import 'package:firebase_auth/firebase_auth.dart';
import '../page_transitions/page_transition.dart';
import 'package:flutter/material.dart';
import '../helper/helper.dart';
import '../utils/utils.dart';
import '../home.dart';
import 'sign_in.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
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
            title: const Text('Sign Up'),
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
                        })
                ),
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
                roundButton(loading: loading, 'Sign Up', () {
                  signup();
                })
              ],
            ),
          )),
    );
  }

  signup() {
    setState(() {
      loading = true;
    });
    _auth
        .createUserWithEmailAndPassword(
            email: emailController.text.toString(),
            password: passController.text.toString())
        .then((value) => {
              setState(() {
                loading = false;
                Utils().toastMessage('Acoount created successfully.', color: Colors.green);
              }),
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => const Home()))
            })
        .onError((error, stackTrace) => {
              setState(() {
                loading = false;
                Utils().toastMessage(error.toString());
              }),
            });
  }
}
