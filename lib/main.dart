import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(Taskapp());
}

class Taskapp extends StatefulWidget {
  const Taskapp({super.key});
  @override
  State<Taskapp> createState() => _Taskappstate();
}

class _Taskappstate extends State<Taskapp>{
  @override
  Widget build(BuildContext conetext){
    return MaterialApp(
 debugShowCheckedModeBanner: false,
 home: Homepage(),
    );
  }
}
   