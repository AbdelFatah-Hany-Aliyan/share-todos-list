import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddNewEmploye extends StatefulWidget {
  const AddNewEmploye({super.key});

  @override
  State<AddNewEmploye> createState() => _AddNewEmployeState();
}

final FirebaseFirestore _firestore = FirebaseFirestore.instance;
final TextEditingController _eName = TextEditingController();
final TextEditingController _eEmail = TextEditingController();
final TextEditingController _eJopTitle = TextEditingController();

class _AddNewEmployeState extends State<AddNewEmploye> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        actions: [
          const SizedBox(width: 15),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.blue),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Add New Employe",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 241, 228, 228),
      ),
      body: Expanded(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Employe Name",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              TextField(
                controller: _eName,
                decoration: InputDecoration(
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
              SizedBox(height: 20),
              Text(
                "Employe Email",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              TextField(
                controller: _eEmail,
                decoration: InputDecoration(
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
              SizedBox(height: 20),
              Text(
                "Employe Job Title",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              TextField(
                controller: _eJopTitle,
                decoration: InputDecoration(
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
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    _addEmploye();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: Text(
                    "Add Task",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> _addEmploye() async {
  try {
    if (_eName.text.isEmpty ||
        _eEmail.text.isEmpty ||
        _eJopTitle.text.isEmpty) {
    } else {
      await _firestore
          .collection('emploies')
          .doc()
          .set({
            'name': _eName.text,
            'email': _eEmail.text,
            'jobTitle': _eJopTitle.text,
          })
          .then((value) {
            print('Employe added successfully');
            // Clear the text fields after adding
            _eName.clear();
            _eEmail.clear();
            _eJopTitle.clear();
          });
    }
  } catch (e) {
    print('Error adding favorite: $e');
  }
}
