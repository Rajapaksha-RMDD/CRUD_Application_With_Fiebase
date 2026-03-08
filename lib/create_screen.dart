import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  // Controllers to capture user input
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _degreeController = TextEditingController();

  // Function to save data to Firebase Firestore
  void _submitData() {
    final String name = _nameController.text;
    final String id = _idController.text;
    final String degree = _degreeController.text;

    if (name.isNotEmpty && id.isNotEmpty && degree.isNotEmpty) {
      FirebaseFirestore.instance
          .collection('students')
          .doc(id)
          .set({
            'name': name,
            'id': id,
            'degree': degree,
            'timestamp': FieldValue.serverTimestamp(),
          })
          .then((value) {
            // Success feedback
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Student Record Created!')),
            );
            // Clear fields
            _nameController.clear();
            _idController.clear();
            _degreeController.clear();
          })
          .catchError((error) {
            // Error feedback
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Failed to add: $error')));
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Student'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                labelText: 'Student ID',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _degreeController,
              decoration: const InputDecoration(
                labelText: 'Degree',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitData,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: const Text(
                'Submit',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
