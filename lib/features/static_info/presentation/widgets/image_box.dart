import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageBox extends StatelessWidget {
  
  final String name, img;
  final Function() onPressed;

  const ImageBox(
      {super.key,
      required this.img,
      required this.name,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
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
}
