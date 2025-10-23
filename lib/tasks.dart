import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'History.dart';

Future<void> saveTasks(List<String> tasks) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('tasks', tasks);
}

Future<List<String>> loadTasks() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getStringList('tasks') ?? [];
}

class TaskPage extends StatefulWidget {
  final List<String> tasks;

  const TaskPage({super.key, required this.tasks});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  late List<String> _localTasks;

  @override
  void initState() {
    super.initState();
    _localTasks = List.from(widget.tasks); // Make a local copy
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("Your Tasks"),
      ),
      body: _localTasks.isEmpty
          ? const Center(child: Text("No Task Yet!!"))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,

                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => history(
                                getTask:()=>_localTasks,
                                ),
                              ),
                            );
                          },
                          child: Text("History"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              226,
                              189,
                              57,
                            ),
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            _localTasks.clear();
                          });
                          await saveTasks(_localTasks);
                        },
                        child: Text("Delete All"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _localTasks.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(
                          title: Text(_localTasks[index]),
                          trailing: const Icon(
                            Icons.delete,
                            color: Colors.grey,
                          ),
                          onTap: () async {
                            setState(() {
                              _localTasks.removeAt(index);
                            });
                            await saveTasks(_localTasks);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
