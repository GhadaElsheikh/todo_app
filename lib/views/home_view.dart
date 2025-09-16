import 'package:flutter/material.dart';
import 'package:todo_app/views/add_task_view.dart';
import 'package:todo_app/views/completed_tasks_view.dart';
import 'package:todo_app/widgets/task_actions.dart';
import 'package:todo_app/widgets/task_tile.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static String id = 'home view';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD6D7EF),
      appBar: AppBar(
        title: Text('TODO APP'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 32),
            child: Icon(
              Icons.calendar_month_outlined,
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff9395D3),
        shape: CircleBorder(),
        onPressed: () {
          Navigator.pushNamed(context, AddTaskView.id);
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 32,
          horizontal: 16,
        ),
        child: TaskTile(
          trailing: TaskActions(),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          onTap: (val) {
            if (val == 1) {
              Navigator.pushNamed(context, CompletedTasksView.id);
            }
          },
          items: [
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.list,
                ),
                label: 'All'),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.done,
                ),
                label: 'Completed')
          ]),
    );
  }
}
