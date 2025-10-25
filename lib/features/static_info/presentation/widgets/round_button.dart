import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String text;
  final bool loading;
  final Function() onPressed;
  const RoundButton(
      {super.key,
      required this.text,
      this.loading = false,
      required this.onPressed
      });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
        child: ElevatedButton(
            onPressed: onPressed,
            child: loading
                ? const CircularProgressIndicator()
                : Text(
                    text,
                    style: const TextStyle(fontSize: 20, color: Colors.black),
                  )),
      ),
    );
  }
}
