
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Addfile extends StatefulWidget {
  const Addfile({super.key});
  @override
  State<Addfile> createState() => _AddfileState();
}

class _AddfileState extends State<Addfile> {
  final TextEditingController _name = TextEditingController();

  Future<void> _saveToCloud() async {
    final user = FirebaseAuth.instance.currentUser;

    if (_name.text.isNotEmpty && user != null) {
      await FirebaseFirestore.instance.collection('files').add({
        'name': _name.text,
        'userId': user.uid,
        'date': DateTime.now(),
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إضافة ملف جديد"), backgroundColor: Colors.blueGrey),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(controller: _name, decoration: const InputDecoration(labelText: "اسم الملف", border: OutlineInputBorder())),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveToCloud, child: const Text("حفظ في السحابة")),
          ],
        ),
      ),
    );
  }
}