import 'package:flutter/material.dart';
import 'package:sqflitecourse/appNotes.dart/addnotes.dart';
import 'package:sqflitecourse/appNotes.dart/home.dart';
import 'package:sqflitecourse/sqldb/home%20test.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Sqflite', home: HomeApp(),
    routes: {"addnotes" : (context) => Addnotes()},
    );
  }
}
