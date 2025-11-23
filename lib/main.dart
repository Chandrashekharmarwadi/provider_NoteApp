import 'package:flutter/material.dart';
import 'package:my_practice_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

import 'Screens/home.dart';


void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NotesProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'My App',
        home: HomeScreen(),
      ),
    );
  }
}
