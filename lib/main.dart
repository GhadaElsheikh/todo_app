import 'package:flutter/material.dart';
import 'package:todo_app/views/add_task_view.dart';
import 'package:todo_app/views/completed_tasks_view.dart';
import 'package:todo_app/views/edit_task_view.dart';
import 'package:todo_app/views/home_view.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          color: Color(0xff9395D3),
          titleTextStyle: TextStyle(
            fontFamily: 'Jost',
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
          titleSpacing: 32,
          iconTheme: IconThemeData(
            size: 36,
            color: Colors.white,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      routes: {
        HomeView.id: (context) => HomeView(),
        AddTaskView.id: (context) => AddTaskView(),
        EditTaskView.id: (context) => EditTaskView(),
        CompletedTasksView.id: (context) => CompletedTasksView(),
      },
      initialRoute: HomeView.id,
    );
  }
}
