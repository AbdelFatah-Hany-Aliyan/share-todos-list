import 'package:flutter/material.dart';
import 'package:shared_todos/views/employe/drawer_employe.dart';
import 'package:shared_todos/utilities/utilities.dart';

final TextEditingController userNameController = TextEditingController();

class LoginAsEmploye extends StatelessWidget {
  const LoginAsEmploye({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login As Employe'),
        backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      ),
      backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text("Login As Employe", style: TextStyle(fontSize: 24)),
            // SizedBox(height: 50),
            TextField(
              controller: userNameController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),
            SizedBox(height: 50),
            TextField(
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                userName = userNameController.text;
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainScreenEmploye()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.blue,
              ),
              child: Text("LogIn", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
