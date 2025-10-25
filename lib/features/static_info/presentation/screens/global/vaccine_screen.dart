import 'package:flutter/material.dart';

class GlobalVaccine extends StatelessWidget {
  final String title;
  final List titles;
  final List subTitles;
  const GlobalVaccine(
      {super.key,
      required this.title,
      required this.titles,
      required this.subTitles});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: ListView.builder(
          itemCount: titles.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Card(
                elevation: 3,
                child: ListTile(
                  leading: Text('${index + 1}', style: const TextStyle(fontSize: 16),),
                  title: Text(titles[index]),
                  subtitle: Text('Day  ${subTitles[index]}'),
                  trailing: IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_forward_ios)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
