import 'package:flutter/material.dart';

class ExpenseBox extends StatelessWidget {

  final String title, balance;
  final Function()? onPressed;
  final IconData icon;
  final Color color;

  const ExpenseBox(
      {super.key,
      required this.icon,
      required this.color,
      required this.title,
      required this.balance,
      this.onPressed
      });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.5),
                spreadRadius: 1,
                blurRadius: 7,
                blurStyle: BlurStyle.inner,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(title,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.white)),
                    Text(
                      balance,
                      style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    )
                  ],
                ),
                Icon(
                  icon,
                  color: Colors.white,
                  size: 30,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}