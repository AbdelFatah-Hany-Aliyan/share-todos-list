import 'package:flutter/material.dart';
import 'package:shared_todos/views/employe/assigned_tome.dart';
import 'package:shared_todos/views/employe/my_tasks.dart';

class MainScreenEmploye extends StatefulWidget {
  const MainScreenEmploye({super.key});

  @override
  State<MainScreenEmploye> createState() => _MainScreenState();
}

int _selectedIndex = 0;
final List<Widget> pages = [const MyTasks(), const AssignedToMeTasks()];

class _MainScreenState extends State<MainScreenEmploye> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      appBar: AppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Drawer Header',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: const Text('My Tasks'),
              onTap: () {
                setState(() {
                  _selectedIndex = 0;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Assigned to Me'),
              onTap: () {
                setState(() {
                  _selectedIndex = 1;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('logout'),

              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: pages[_selectedIndex],
    );
  }
}
