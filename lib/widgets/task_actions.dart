import 'package:flutter/material.dart';
import 'package:todo_app/views/edit_task_view.dart';

class TaskActions extends StatelessWidget {
  const TaskActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
            onPressed: () {
              Navigator.pushNamed(context, EditTaskView.id);
            },
            icon: Icon(
              Icons.edit_outlined,
              color: Color(0xff9395D3),
            )),
        IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.delete_outlined,
              color: Color(0xff9395D3),
            )),
        IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.check_circle_outline,
              color: Color(0xff9395D3),
            ))
      ],
    );
  }
}
