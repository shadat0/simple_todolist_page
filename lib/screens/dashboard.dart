
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_todolist_page/screens/add_task.dart';
import 'package:simple_todolist_page/screens/task_details.dart';
import 'package:simple_todolist_page/widgets/task.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isPotrait = MediaQuery.orientationOf(context) == .portrait;
    final List<Widget> tasks = [
      // list of task
      Task(
        taskId: 'ID: 01',
        taskName: 'Market Research',
        taskTime: '10:00 AM (10 minutes ago)',
        taskStatus: 'Done',
        taskIcon: Icons.business_center,
        iconColor: Colors.pinkAccent.shade200,
        statusColor: Colors.deepPurpleAccent,
      ),
      Task(
        taskId: 'ID: 02',
        taskName: 'Competitive Analysis',
        taskTime: '12:00 PM',
        taskStatus: 'In Progress',
        taskIcon: Icons.business_center,
        iconColor: Colors.pinkAccent.shade200,
        statusColor: Colors.deepOrange,
      ),
      Task(
        taskId: 'ID: 03',
        taskName: 'Create Low-fidelity Wireframe',
        taskTime: '07:00 PM',
        taskStatus: 'To-do',
        taskIcon: Icons.contacts,
        iconColor: Colors.deepPurpleAccent,
        statusColor: Colors.blue,
      ),
      Task(
        taskId: 'ID: 04',
        taskName: 'How to pitch a Design Sprint',
        taskTime: '09:00 PM',
        taskStatus: 'To-do',
        taskIcon: Icons.menu_book,
        iconColor: Colors.deepOrange,
        statusColor: Colors.blue,
      ),

    ];

    return Scaffold(
      appBar: AppBar(title: Text("To-Do List", style: GoogleFonts.openSans(fontSize: 30, fontWeight: FontWeight.bold),)),


// scrolling and responsiveness
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. The main task layout takes up all available vertical space
            Expanded(
              child: isPotrait
                  ? PotraitLayout(tasks)
                  : LandscapeLayout(tasks),
            ),

            // bottom button - elevated.fixed
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 35.0),
              child: SizedBox(
                width: double.infinity, // Makes the button span across the bottom neatly
                height: 50,             // Gives the button a good touch target size
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,     // Button background color
                    foregroundColor: Colors.white,      // Text color inside the button
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // Clean rounded corners
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const AddTask()),
                    );
                  },
                  child: Text('Add Task', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//reusing code from habit-card practice (listview and gridview)
class PotraitLayout extends StatelessWidget {
  const PotraitLayout(this.tasks, {super.key});
  final List<Widget> tasks;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const TaskDetails()),
            );
          },
          child: Dismissible(
            onDismissed: (direction) {
              debugPrint('Dismissed : $direction');
            },
            key: Key(tasks[index].toString()),
            direction: DismissDirection.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: tasks[index],
            ),
          ),
        );
      },
    );
  }
}

class LandscapeLayout extends StatelessWidget {
  const LandscapeLayout(this.tasks, {super.key});
  final List<Widget> tasks;

  @override
  Widget build(BuildContext context) {
    // Divided by 2 matching your crossAxisCount
    final cardWidth = (MediaQuery.sizeOf(context).width - 32) / 2;

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: cardWidth / 145, // Using your safe height ratio fix!
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return tasks[index];
      },
    );
  }
}