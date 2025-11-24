import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase/pages/adduser.dart';
import 'package:firebase/pages/updateuser.dart';

class FirestoreCrud extends StatefulWidget {
  const FirestoreCrud({super.key});

  @override
  State<FirestoreCrud> createState() => _FirestoreCrudState();
}

class _FirestoreCrudState extends State<FirestoreCrud> {
  final dbRef = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Database Firestore")),
      body: StreamBuilder<QuerySnapshot>(
        stream: dbRef.orderBy('name', descending: false).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasData) {
            List<Map<String, dynamic>> users = [];
            for (var doc in snapshot.data!.docs) {
              users.add(doc.data() as Map<String, dynamic>);
            }

            return ListView(
              children: [
                for (var user in users)
                  ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Updateuser(user: user),
                        ),
                      );
                    },
                    title: Text(user['name'] ?? ''),
                    subtitle: Text(user['email'] ?? ''),
                    trailing: IconButton(
                      onPressed: () async {
                        await dbRef.doc(user['id']).delete();
                      },
                      icon: const Icon(Icons.delete),
                    ),
                  ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Adduser()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
