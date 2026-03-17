import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> tasks = [
    Task(
      title: 'Complete Flutter UI',
      courseCode: 'CSI411',
      dueDate: DateTime(2024, 7, 15),
    ),
    Task(
      title: 'Write Research Paper',
      courseCode: 'ENG301',
      dueDate: DateTime(2024, 7, 22),
    ),
    Task(
      title: 'Prepare Presentation Slides',
      courseCode: 'COM205',
      dueDate: DateTime(2024, 7, 29),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksString = prefs.getString('tasks');
    if (tasksString != null) {
      setState(() {
        tasks = (jsonDecode(tasksString) as List)
            .map((i) => Task.fromJson(i))
            .toList();
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task List')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskTile(
            task: tasks[index],
            onChanged: (bool? newValue) {
              setState(() {
                tasks[index].isComplete = newValue!;
                _saveTasks();
              });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog() {
    String title = '';
    String courseCode = '';
    DateTime? dueDate;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Add New Task'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TextField(
                    decoration: InputDecoration(labelText: 'Task Title'),
                    onChanged: (value) {
                      title = value;
                    },
                  ),
                  TextField(
                    decoration: InputDecoration(labelText: 'Course Code'),
                    onChanged: (value) {
                      courseCode = value;
                    },
                  ),
                  ListTile(
                    title: Text(
                      dueDate == null
                          ? 'Select Due Date'
                          : 'Due Date: ${DateFormat('dd/MM/yyyy').format(dueDate!)}',
                    ),
                    trailing: Icon(Icons.calendar_today),
                    onTap: () async {
                      final DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2025),
                      );
                      if (pickedDate != null) {
                        setState(() {
                          dueDate = pickedDate;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  child: Text('Cancel'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                ElevatedButton(
                  child: Text('Save'),
                  onPressed: () {
                    if (title.isNotEmpty &&
                        courseCode.isNotEmpty &&
                        dueDate != null) {
                      this.setState(() {
                        tasks.add(
                          Task(
                            title: title,
                            courseCode: courseCode,
                            dueDate: dueDate!,
                          ),
                        );
                        _saveTasks();
                      });
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class TaskTile extends StatelessWidget {
  final Task task;
  final void Function(bool?)? onChanged;

  const TaskTile({super.key, required this.task, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    task.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Course: ${task.courseCode}',
                    style: TextStyle(fontSize: 14),
                  ),
                  Text(
                    'Due: ${DateFormat('dd/MM/yyyy').format(task.dueDate)}',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            Checkbox(value: task.isComplete, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
