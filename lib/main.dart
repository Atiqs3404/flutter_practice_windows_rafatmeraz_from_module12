import 'package:flutter/material.dart';
import 'package:todo_app/home_screen.dart';

// Create an app to manage your todos
// title, description, status(pending, InProgress, Done), createdAt
// List will hold the todos
// New screen for create todos


void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}
