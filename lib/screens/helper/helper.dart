import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

// Image box for all breeds
Widget imageBox(name, img, onPressed) {
  return Column(
    children: [
      InkWell(
        onTap: onPressed,
        child: Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: CachedNetworkImageProvider(img), fit: BoxFit.fill),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(.5),
                  spreadRadius: 1,
                  blurRadius: 7,
                  blurStyle: BlurStyle.inner,
                  offset: const Offset(0, 3), // changes position of shadow
                )
              ],
            )),
      ),
      const SizedBox(height: 10),
      Text(
        name,
        style: const TextStyle(fontSize: 20),
      )
    ],
  );
}

// Header for every screen
Widget header(size) {
  return Container(
      margin: const EdgeInsets.all(20),
      height: size,
      decoration: BoxDecoration(
        image: const DecorationImage(
            image: CachedNetworkImageProvider(
                'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEin7XHKktk-LTvHwLLSvYTJoV5pZyoMjcchcQx7X0gnQxewNVykMBVvo9Iw0JDgM7no58_YnOVbEfrZ_MaepMhyphenhyphen5ULpJmoXFxQVcN-d5to5UTBuVzELtLcf0m4wRsyIQHBQjjBYjt6UvZmf2Oj_nvixgiqMxOGYXdg0lGBWqYIInWb-xUJHxqOKAtglDaLD/s1000/10873839.jpg'),
            fit: BoxFit.fill),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.5),
            spreadRadius: 1,
            blurRadius: 7,
            blurStyle: BlurStyle.inner,
            offset: const Offset(0, 3), // changes position of shadow
          )
        ],
      ));
}

//Custom TextFeild with label
Widget textBox(hint, controller,
    {type = TextInputType.number,
    obscureText = false,
    isSuffix = false,
    isPrefix = false,
    validate = false,
    prefixIcon = Icons.abc,
    errorText = "This Field can't be Empty",
    suffixButton}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: TextField(
        obscureText: obscureText,
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          labelText: hint,
          errorText: validate ? errorText : null,
          suffixIcon: isSuffix ? suffixButton : null,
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

//Custom Button
Widget roundButton(text, onPressed, {loading = false}) {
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
