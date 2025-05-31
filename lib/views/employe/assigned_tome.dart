import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_todos/utilities/utilities.dart';

class AssignedToMeTasks extends StatefulWidget {
  const AssignedToMeTasks({super.key});

  @override
  State<AssignedToMeTasks> createState() => _AssignedToMeTasksState();
}

final queryTasks = FirebaseFirestore.instance.collection(
  'asigned_to_tasks',
); // Replace with actual user email

class _AssignedToMeTasksState extends State<AssignedToMeTasks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
            child: Text(
              "Assigned To Me Tasks",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder(
              stream: queryTasks.orderBy('').snapshots(),
              builder: (context, snapShot) {
                final tasks = snapShot.data!.docs;
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapShot.hasError) {
                  return const Center(child: Text('Error loading tasks'));
                }
                if (tasks.isEmpty) {
                  return const Center(child: Text('No tasks assigned'));
                }
                if (snapShot.hasData) {
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   SnackBar(
                  //     content: Text(
                  //       "You have ${tasks.length} tasks assigned to you",
                  //     ),
                  //     duration: const Duration(seconds: 2),
                  //   ),
                  // );
                  return ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      if (tasks[index]['asigned to'].toString() == userName) {
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 8.0,
                          ),
                          child: ListTile(
                            title: Text(tasks[index]['title']!.toString()),
                            trailing: Text(
                              'Due To/ ${tasks[index]['due to']!.toString()}',
                            ),
                          ),
                        );
                      } else {
                        return Center(child: Text("No Tasks Assigned To You!"));
                      }
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}
