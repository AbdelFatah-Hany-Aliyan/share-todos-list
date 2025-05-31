import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_todos/views/maneger/add_new_employe.dart';

class EmploiesPage extends StatefulWidget {
  const EmploiesPage({super.key});

  @override
  State<EmploiesPage> createState() => _EmploiesPageState();
}

final CollectionReference emploies = FirebaseFirestore.instance.collection(
  'emploies',
);

class _EmploiesPageState extends State<EmploiesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
            child: Text(
              "Emploies",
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
              stream: emploies.snapshots(),
              builder: (context, snapshot) {
                final emploiesList = snapshot.data!.docs;
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (emploiesList.isEmpty) {
                  return const Center(
                    child: Text(
                      "No Emploies Found",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  );
                }
                if (snapshot.hasData) {
                  return ListView.builder(
                    itemCount: emploiesList.length,
                    itemBuilder: (context, index) {
                      final task = emploiesList[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 8.0,
                        ),
                        child: ListTile(
                          title: Text(task['name']!),
                          subtitle: Text(task['email']!),
                          trailing: Text(task['jobTitle']!),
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

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNewEmploye()),
          );
        },
        backgroundColor: const Color.fromARGB(255, 241, 228, 228),
        child: Icon(Icons.person_add, color: Colors.blue),
      ),
    );
  }
}
