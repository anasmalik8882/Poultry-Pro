import 'package:flutter/material.dart';

class GlobalTips extends StatelessWidget {
  final String title;
  final List tips, temperature, days;
  const GlobalTips(
      {super.key,
      required this.title,
      required this.tips,
      required this.days,
      required this.temperature});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: ListView.builder(
          itemCount: tips.length,
          itemBuilder: (context, index) {
            return index == 0
                ? Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10, top: 15),
                    child: Card(
                      color: Colors.grey[300],
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: SizedBox(
                          height: 50,
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 2,
                                  child: Center(
                                      child: Text(
                                    days[index],
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))),
                              Expanded(
                                  flex: 6,
                                  child: Center(
                                      child: Text(
                                    tips[index],
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ))),
                              Expanded(
                                  flex: 4,
                                  child: Center(
                                      child: Text(
                                    temperature[index],
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  )))
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Card(
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          children: [
                            Expanded(
                                flex: 3,
                                child: Center(
                                    child: Text(
                                  days[index],
                                  style: const TextStyle(fontSize: 16),
                                ))),
                            const Expanded(flex: 1, child: SizedBox()),
                            Expanded(
                                flex: 7,
                                child: Center(
                                    child: Text(
                                  tips[index],
                                  style: const TextStyle(fontSize: 16),
                                ))),
                            Expanded(
                                flex: 4,
                                child: Center(
                                    child: Text(
                                  temperature[index],
                                  style: const TextStyle(fontSize: 16),
                                )))
                          ],
                        ),
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
