import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled1/home_screen.dart';
import 'package:untitled1/onBoarding.dart';

bool enter = false;



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences sh = await SharedPreferences.getInstance();
  enter = sh.getBool("entered") ?? false;
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'todo',
      debugShowCheckedModeBanner: false,
      home: enter == true ? HomeScreen() : onBoarding(),
    ); 

  }}