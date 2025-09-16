import 'package:flutter/material.dart';
import 'package:todo_app/widgets/task_tile.dart';

class CompletedTasksView extends StatelessWidget {
  const CompletedTasksView({super.key});

  static String id = 'completed tasks view';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Completed Tasks'),
      ),
      body: TaskTile(),
    );
  }
}
