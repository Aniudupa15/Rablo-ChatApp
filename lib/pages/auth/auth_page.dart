import 'package:chatapp/pages/auth/login_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../home_page.dart'; // Ensure this contains UserHome or your default home

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  _AuthPageState createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLoading = true;
  User? user;

  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? currentUser) {
      if (mounted) {
        setState(() {
          user = currentUser;
          isLoading = false;
        });
      }
    });
  }

  Widget getHomePage() {
    if (user == null) {
      return  LoginPage(); // Or a LoginPage if you have one
    } else {
      return HomePage(); // Always go to UserHome for all users
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : getHomePage(),
    );
  }
}
