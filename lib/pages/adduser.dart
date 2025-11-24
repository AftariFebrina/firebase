import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Adduser extends StatefulWidget {
  const Adduser({super.key});

  @override
  State<Adduser> createState() => _AdduserState();
}

class _AdduserState extends State<Adduser> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  final dbReferences = FirebaseFirestore.instance.collection("users");
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add User")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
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
                    setState(() {
                      loading = true;
                    });

                    String id =
                        DateTime.now().microsecondsSinceEpoch.toString();

                    await dbReferences.doc(id).set({
                      'id': id,
                      'name': name.text,
                      'email': email.text,
                    });

                    setState(() {
                      loading = false;
                    });

                    Navigator.pop(context);
                  },
                  child: const Text('Simpan'),
                ),
              ],
            ),
    );
  }
}
