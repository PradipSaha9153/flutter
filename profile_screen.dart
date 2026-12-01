import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            child: Icon(
              Icons.person,
              size: 50,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Student Name',
            style: TextStyle(fontSize: 24),
          ),
          SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(Icons.email),
              title: Text('student@gmail.com'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.phone),
              title: Text('9876543210'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.school),
              title: Text('MCA'),
            ),
          ),
        ],
      ),
    );
  }
}
