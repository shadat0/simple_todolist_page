
import 'package:flutter/material.dart';
import 'package:simple_todolist_page/widgets/task.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.orientationOf(context) == .portrait;

    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // test instance
            Task(
              taskId: 'ID: 01',
              taskName: 'Market Research',
              taskTime: '10:00 AM (10 minutes ago)',
              taskStatus: 'Done',
              taskIcon: Icons.business_center,
              IconColor: Colors.purpleAccent,
              statusColor: Colors.deepPurpleAccent,
            ),
          ],
        ),
      ),
    );
  }
}