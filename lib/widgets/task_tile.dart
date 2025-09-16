import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, this.trailing});

  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: ListTile(
            title: Text(
              'Task Title',
              style: TextStyle(
                color: Color(0xff9395D3),
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              'Task Details',
              style: TextStyle(
                color: Colors.black,
              ),
              softWrap: true,
            ),
            trailing: trailing),
      ),
    );
  }
}
