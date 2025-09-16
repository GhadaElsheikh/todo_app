import 'package:flutter/material.dart';

class EditTaskView extends StatelessWidget {
  const EditTaskView({super.key});

  static String id = 'edit task view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Title',
              ),
            ),
            TextField(
              decoration: InputDecoration(
                hintText: 'Detail',
              ),
            ),
            SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text('Add'),
                  style: ButtonStyle(
                      backgroundColor:
                          WidgetStateProperty.all(Color(0xff9395D3))),
                ))
          ],
        ),
      ),
    );
  }
}
