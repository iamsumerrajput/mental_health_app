import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../home/dashboard.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  bool loading = false;

  signup() async {
    try {
      setState(() => loading = true);

      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text,
        password: password.text,
      );

      // Save name
      await FirebaseAuth.instance.currentUser!.updateDisplayName(name.text);

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => DashboardScreen()));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Signup Failed: $e")));
    }
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 5,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Create Account",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  TextField(
                      controller: name,
                      decoration: InputDecoration(labelText: "Name")),
                  TextField(
                      controller: email,
                      decoration: InputDecoration(labelText: "Email")),
                  TextField(
                      controller: password,
                      decoration: InputDecoration(labelText: "Password"),
                      obscureText: true),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: loading ? null : signup,
                    child: loading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text("Sign Up"),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
