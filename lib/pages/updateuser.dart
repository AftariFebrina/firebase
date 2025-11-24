import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updateuser extends StatefulWidget {
  final Map<String, dynamic> user;
  const Updateuser({super.key, required this.user});

  @override
  State<Updateuser> createState() => _UpdateuserState();
}

class _UpdateuserState extends State<Updateuser> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  final dbReferences = FirebaseFirestore.instance.collection("users");

  @override
  void initState() {
    super.initState();
    name.text = widget.user['name'] ?? '';
    email.text = widget.user['email'] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update User')),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          TextFormField(
            controller: name,
            decoration: const InputDecoration(hintText: 'Nama'),
          ),
          const SizedBox(height: 15),
          TextFormField(
            controller: email,
            decoration: const InputDecoration(hintText: 'Email'),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              await dbReferences.doc(widget.user['id']).update({
                'name': name.text,
                'email': email.text,
              });
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
}
