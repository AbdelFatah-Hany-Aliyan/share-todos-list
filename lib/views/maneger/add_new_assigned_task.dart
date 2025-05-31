import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:intl/intl.dart';

class AddNewAssignedTask extends StatefulWidget {
  const AddNewAssignedTask({super.key});

  @override
  State<AddNewAssignedTask> createState() => _AddNewAssignedTaskState();
}

final FirebaseFirestore _firestore = FirebaseFirestore.instance;
final TextEditingController _dateController = TextEditingController();
final TextEditingController _taskTitle = TextEditingController();
final TextEditingController _taskDecription = TextEditingController();

String? selectedEmploye;

class _AddNewAssignedTaskState extends State<AddNewAssignedTask> {
  List<String> emploies = [];

  @override
  void initState() {
    super.initState();
    fetchTaskTypes();
  }

  void fetchTaskTypes() async {
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('emploies').get();

    List<String> types =
        snapshot.docs.map((doc) => doc['name'].toString()).toList();

    setState(() {
      emploies = types;
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime now = DateTime.now();
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
      // locale: const Locale('ar'), // لو بدك التقويم بالعربي
    );

    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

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
              "Add New Task",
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
                "Title",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              TextField(
                controller: _taskTitle,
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
                "Disciption",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              TextField(
                controller: _taskDecription,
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
                "Due Date",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              TextFormField(
                controller: _dateController,
                readOnly: true, // يمنع الكتابة اليدوية
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),

                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
                onTap: () => _selectDate(context),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى اختيار تاريخ';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Text(
                "Assign To",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              dropDownMenu(),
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
                    _addAssignedToTask();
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

  DropdownButtonFormField2<String> dropDownMenu() {
    return DropdownButtonFormField2<String>(
      dropdownStyleData: DropdownStyleData(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        offset: const Offset(0, 0),
        elevation: 0,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
      ),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.blue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.blue, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 0.0),
      ),
      value: null,
      items:
          emploies.map((type) {
            return DropdownMenuItem<String>(value: type, child: Text(type));
          }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          selectedEmploye = newValue!;
        });
      },
    );
  }
}

Future<void> _addAssignedToTask() async {
  try {
    if (_dateController.text.isEmpty ||
        _taskDecription.text.isEmpty ||
        _taskTitle.text.isEmpty ||
        selectedEmploye!.isEmpty) {
    } else {
      await _firestore
          .collection('asigned_to_tasks')
          .doc()
          .set({
            'title': _taskTitle.text,
            'description': _taskDecription.text,
            'due to': _dateController.text,
            'asigned to': selectedEmploye,
            'status': 'New',
          })
          .then((value) {
            print('Employe added successfully');
            // Clear the text fields after adding
            _dateController.clear();
            _taskDecription.clear();
            _taskTitle.clear();
            selectedEmploye = null;
          });
    }
  } catch (e) {
    print('Error adding favorite: $e');
  }
}
