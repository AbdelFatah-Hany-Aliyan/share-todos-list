import 'package:flutter/material.dart';
import 'package:shared_todos/views/maneger/drawer_meneger.dart';

class LoginAsManeger extends StatelessWidget {
  const LoginAsManeger({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login As Manegar'),
        backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      ),
      backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //   Text("Login As Menger", style: TextStyle(fontSize: 24)),
            //   SizedBox(height: 50),
            //   TextField(
            //     decoration: InputDecoration(
            //       labelText: "Email",
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(8),
            //         borderSide: BorderSide(color: Colors.blue),
            //       ),
            //       focusedBorder: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(8),
            //         borderSide: BorderSide(color: Colors.blue, width: 2),
            //       ),
            //     ),
            //   ),
            //   SizedBox(height: 50),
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
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainScreen()),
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
