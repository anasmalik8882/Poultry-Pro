import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final double size;
  const Header({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.all(20),
        height: size,
        decoration: BoxDecoration(
          image: const DecorationImage(
              image: CachedNetworkImageProvider(
                  'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEiwq8yFspe8TM0aVpxsr-QotooOOTLUfhwnH9XKeglgLY2A6njo_4YD47btRc04CXDe8tm-hUkO9FuC_NIuTHWlvkfHmgl3l0T875VaXa5TPPAqtspy1gaKWik5T23X6VbVetGwQVzpv7YOolLogOHH7WTPjPVzesv7j4i4dZlAcn71KEkvTg2i01oA4oEu/s320/Capture.PNG'),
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
}
