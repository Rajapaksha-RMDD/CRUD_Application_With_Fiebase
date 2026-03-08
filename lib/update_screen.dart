import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UpdateScreen extends StatefulWidget {
  final String docId;
  final String currentName;
  final String currentDegree;

  const UpdateScreen({
    super.key,
    required this.docId,
    required this.currentName,
    required this.currentDegree,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  late TextEditingController nameController;
  late TextEditingController degreeController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    degreeController = TextEditingController(text: widget.currentDegree);
  }

  void updateStudent() {
    FirebaseFirestore.instance
        .collection('students')
        .doc(widget.docId)
        .update({'name': nameController.text, 'degree': degreeController.text})
        .then((_) {
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Updated!')));
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Student")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: degreeController,
              decoration: const InputDecoration(labelText: "Degree"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateStudent,
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
