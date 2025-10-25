import '../../../../../core/utils/page_transition.dart';
import '../chicken_breeds/fancy_demo/fancy.dart';
import '../chicken_breeds/broiler/broiler.dart';
import '../chicken_breeds/misri/misri.dart';
import '../chicken_breeds/layer/layer.dart';
import 'package:flutter/material.dart';
import '../global/options_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return OptionsScreen(
        title: 'Home',
        name1: 'Broiler',
        name2: 'Layer',
        name3: 'Misri',
        name4: 'Fancy',
        image1: broiler,
        image2: layer,
        image3: misri,
        image4: fancy,
        ontap1: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const Broiler()));
        },
        ontap2: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const Layer()));
        },
        ontap3: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const Misri()));
        },
        ontap4: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const Fancy()));
        });
  }
}

const broiler =
    'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgKkXIjpoXdRlTbom8z61IC-FgT5NDYjgK7HSRi9C3Oe5lYL4gcefKx2F6TxqG33PJZLhTsvI2jHcSrN7ook6SvmtYCiirkAhIm1btz-_DdAGcCHnR8X1XuxJmX2SfMWrwQDg8Zie4w9g63s7TEYDGF4sKLl8GxEtk67iuijX-5UxukJZJ3ZpALYKdjtTPX/s320/Broiler.JPG';
const layer =
    'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjwYXXmkDDovxZo0ltU-qAOGMl_Wx6a6HdF-kQFDTD30NL3b7zZiF3s2p_TFaa_E6c5rKXYZ4URkYbpJ9g9_UwBeP6RSwOj8Gqij1N6dRHrVY_-DAzDSpsK_DpZDAm9YN74b6mzmvFDOQLaTBddPOe_k2sSyVyyBe2jX9cv8MiiUr74fuTlvRbtoHSpuijY/s1280/Layer.JPG';
const misri =
    'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgSoUnvX6DmasRr4KXkL73OAZLEVHfasqkBi-CkUSfcI1i_u5kLeMX9phBqtYIDEypGmxE8S2hiNq9RPvTIfzou3COCr01WPR5IkVohLOdrPOy6pn7Y8xRrv__LFnTX631I_YTzHFFIl8YuzU56RYE15DyLImZzlnwKIw_ITfiPiHFyEW7Hy9ybWPPceofv/s1280/Misri.JPG';
const fancy =
    'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEic5sYYrUl24bggxt3YxY1VZf8VcKAJdfu0Jb3tZaPSm5ZOiinwr5RTxFqF5hTYhJf-b1t_SdZqGH7dLvuEZcuVd_gynrJ9d_YmfZmv5OMRebXB7dUMyMiLUXeqEuhOj1pzA0jisGuB-cPY_qFEgqWDomIQH9LBrF5CvlH_yfXik8vfwX2eYl5WidJDAeYq/s1280/Fancy.JPG';
