import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/data_model.dart';
import 'package:flutter/material.dart';

class TaskDetail extends StatelessWidget {
  final DataModel todo;
  final String? phone;
  final bool isOwner;
  const TaskDetail({super.key, required this.todo, required this.isOwner, this.phone});

  String get image =>
      'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjENjloOXKQhbFt48mOWl3pzALQMKpVVGpVgPVhtSxkYaGTLPDriF-YOTObKpG38NmElsDf2yDBRpkz6cd8CsZdL4hiQmvT73_Tq1C32ncJIk-p5vsqJ2TAqPrkDvxuw2piXki8NxgFopEYqSP1yDUcCMgZipJ0LUDOyvsAMjOQH6CPdZQnpiuIecuqGFyH/s320/WhatsApp%20Image%202025-01-19%20at%2012.30.36%20PM.jpeg';
  List get weekDays => [
        ''
        'Monday',
        'Tuesday',
        'wednesday',
        'thursday',
        'friday',
        'saturday',
        'sunday'
      ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: const Text('Task Details'),
          ),
          body: ListView(
            children: [
              Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * .5,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: CachedNetworkImageProvider(image),
                        fit: BoxFit.fill),
                  )),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Text(
                      todo.title,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(border: Border.all()),
                      child: Text(
                        'Description: ${todo.description}',
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(border: Border.all()),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(),
                            const Text('Assigned Deadline:',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(
                                '${todo.deadline!.toDate().day}-${todo.deadline!.toDate().month}-${todo.deadline!.toDate().year} at ${todo.deadline!.toDate().hour}:${todo.deadline!.toDate().minute}'),
                            const SizedBox()
                          ]),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(border: Border.all()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(),
                          const Text('Status:',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(todo.completed ? 'Completed' : 'Not Completed'),
                          const SizedBox()
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              isOwner
                  ? todo.completed == false
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ElevatedButton(
                                onPressed: () {
                                  final Uri url = Uri(
                                      scheme: 'sms',
                                      path: phone,
                                      queryParameters: {
                                        'body':
                                            'THIS IS THE REMINDER FOR YOUR TASK\n\n Task Title: ${todo.title}\n\nDeadline: ${todo.deadline!.toDate()}\n\nTask Details: ${todo.description}'
                                      });
                                  try {
                                    launchUrl(url);
                                  } catch (e) {
                                    debugPrint('The error is: $e');
                                  }
                                },
                                child: const Text('Send Reminder sms')),
                            ElevatedButton(
                                onPressed: () {
                                  final Uri url =
                                      Uri(scheme: 'tel', path: phone);
                                  try {
                                    launchUrl(url);
                                  } catch (e) {
                                    debugPrint('The error is: $e');
                                  }
                                },
                                child: const Text('Make a Call'))
                          ],
                        )
                      : const SizedBox()
                  : const SizedBox(),
              const SizedBox(height: 20)
            ],
          )),
    );
  }
}
