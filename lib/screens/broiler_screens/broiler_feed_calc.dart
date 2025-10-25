import '../global_screens/global_feed_calc.dart';
import 'package:flutter/material.dart';

class BroilerFeedCalc extends StatelessWidget {
  const BroilerFeedCalc({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalFeedCalc(
        title: 'Broiler Feed Calculator', feedCahrt: feedCahrt);
  }
}
final feedCahrt = <int>[
      10,
      12,
      15,
      20,
      22,
      27,
      32,
      36,
      38,
      39,
      43,
      45,
      49,
      52,
      55,
      60,
      65,
      70,
      76,
      83,
      91,
      93,
      95,
      97,
      98,
      100,
      101,
      103,
      110,
      117,
      125,
      133,
      140,
      148,
      150,
      151,
      152,
      153,
      154,
      156,
      158,
      160
    ];