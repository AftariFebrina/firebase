import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:firebase/pages/home.dart';
import 'package:firebase/pages/login.dart';

class Register extends StatefulWidget {
  const Register({super.key});
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool loading = false;

  final FirebaseAuth auth = FirebaseAuth.instance;

  void registerNow() async {
    setState(() => loading = true);

    try {
      await auth.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      await auth.currentUser?.updateDisplayName(name.text.trim());

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Home()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const SizedBox(height: 60),
                  Text(
                    'Register Here',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 30),

                  TextFormField(
                    controller: name,
                    decoration: const InputDecoration(hintText: 'Name'),
                    validator: (v) =>
                        v!.isEmpty ? "Please enter name" : null,
                  ),
                  const SizedBox(height: 15),

                  TextFormField(
                    controller: email,
                    decoration: const InputDecoration(hintText: 'Email'),
                    validator: (v) =>
                        v!.isEmpty ? "Please enter email" : null,
                  ),
                  const SizedBox(height: 15),

                  TextFormField(
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration(hintText: 'Password'),
                    validator: (v) =>
                        v!.isEmpty ? "Please enter password" : null,
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        registerNow();
                      }
                    },
                    child: const Text('Register'),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?"),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const Login()),
                        ),
                        child: const Text('Login Now!'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
