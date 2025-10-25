import 'package:flutter/material.dart';


class CustomTextBox extends StatelessWidget {
  final bool obscureText, validate, isSuffix, isPrefix;
  final TextEditingController controller;
  final String hint, errorText;
  final IconData prefixIcon;
  final Widget? suffixButton;
  final TextInputType type;
  final int maxline;

  const CustomTextBox(
      {super.key,
      this.type = TextInputType.number,
      required this.hint,
      this.maxline = 1,
      this.validate = false,
      this.isSuffix = false,
      this.isPrefix = false,
      this.errorText = "This Field can't be Empty",
      required this.controller,
      this.prefixIcon = Icons.abc,
      this.obscureText = false,
      this.suffixButton});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).brightness == Brightness.light ? Colors.black : Colors.white;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
          obscureText: obscureText,
          controller: controller,
          maxLines: maxline,
          keyboardType: type,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: color),
            labelText: hint,
            labelStyle: TextStyle(color: color),
            errorText: validate ? errorText : null,
            suffixIcon: isSuffix ? suffixButton : null,
            suffixIconColor: color,
            prefixIconColor: color,
            prefixIcon: isPrefix
                ? Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(prefixIcon),
                  )
                : null,
            border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15))),
          )),
    );
  }
}
