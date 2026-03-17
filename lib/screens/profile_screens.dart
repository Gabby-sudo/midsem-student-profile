import 'package:flutter/material.dart';
import 'task_list_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String studentName = "John Doe";
  final String studentId = "1234567890";
  final String programme = "Computer Science";
  final String level = "Level 300";

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Center(
        child: Card(
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                CircleAvatar(
                  radius: 50,
                  child: Text(studentName[0], style: TextStyle(fontSize: 40)),
                ),
                SizedBox(height: 20),
                Text(
                  studentName,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text('ID: $studentId', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text('Programme: $programme', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text('Level: $level', style: TextStyle(fontSize: 16)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement edit profile functionality
                  },
                  child: Text('Edit Profile'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TaskListScreen()),
                    );
                  },
                  child: Text('View task'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
