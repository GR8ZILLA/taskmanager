import 'dart:async';
import 'package:flutter/material.dart';
import 'task_details.dart';
import 'home_screen.dart';

class AddTaskScreeen extends StatefulWidget {
  const AddTaskScreeen({super.key});

  @override
  _AddTaskScreeenState createState() => _AddTaskScreeenState();
}

class _AddTaskScreeenState extends State<AddTaskScreeen> {
  final TextEditingController _taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _taskController,
              decoration: const InputDecoration(
                labelText: 'Task Name',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Logic to add the task can be implemented here
                Navigator.pop(context);
              },
              child: const Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }
}