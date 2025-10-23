import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'tasks.dart';

class history extends StatefulWidget {
  final List<String> Function() getTask;

  const history({super.key, required this.getTask});

  @override
  State<history> createState() => _history();
}

class _history extends State<history> {
  @override
  Widget build(BuildContext context) {
    final tasks = widget.getTask();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.white,
        title: Text("History"),
      ),

      body: tasks.isEmpty
          ? const Center(child: Text("No History"))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(tasks[index]));
              },
            ),
    );
  }
}
