import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_todos/views/maneger/add_new_assigned_task.dart';

class EmploiesTasks extends StatefulWidget {
  const EmploiesTasks({super.key});

  @override
  State<EmploiesTasks> createState() => _EmploiesTasksState();
}

final CollectionReference queryTasks = FirebaseFirestore.instance.collection(
  'asigned_to_tasks',
);

class _EmploiesTasksState extends State<EmploiesTasks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNewAssignedTask()),
          );
        },
        backgroundColor: const Color.fromARGB(255, 241, 228, 228),
        child: Icon(Icons.add_task, color: Colors.blue),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
            child: Text(
              "Emploies Tasks",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
          //     mainAxisSize: MainAxisSize.max,
          //     children:
          //         ['All', 'New', 'Progress', 'Completed'].map((filter) {
          //           final isSelected = selectedFilter == filter;
          //           return ChoiceChip(
          //             label: Text(filter),
          //             selected: isSelected,
          //             onSelected: (_) {
          //               setState(() => selectedFilter = filter);
          //             },
          //             selectedColor: Colors.blue,
          //             labelStyle: TextStyle(
          //               color: isSelected ? Colors.white : Colors.black,
          //             ),
          //           );
          //         }).toList(),
          //   ),
          // ),
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder(
              stream: queryTasks.snapshots(),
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
                  return ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 8.0,
                        ),
                        child: ListTile(
                          title: Text(tasks[index]['title']!.toString()),
                          subtitle: Text(
                            'Assigned to: ${tasks[index]['asigned to']!.toString()}',
                          ),
                          trailing: Text(
                            'Due To/ ${tasks[index]['due to']!.toString()}',
                          ),
                        ),
                      );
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

Color getStatusColor(String status) {
  switch (status) {
    case 'Completed':
      return Colors.green;
    case 'Progress':
      return Colors.yellow;
    case 'New':
      return Colors.red;
    default:
      return Colors.grey;
  }
}
