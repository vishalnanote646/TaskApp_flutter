import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'tasks.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveTasks(List<String> tasks) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('tasks', tasks);
}

Future<List<String>> loadTasks() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getStringList('tasks') ?? [];
}

void main() {
  runApp(Homepage());
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _homemain();
}

class _homemain extends State<Homepage> {
  final TextEditingController _controller = TextEditingController();
  int currentIndex = 0;
  List<String> tasks = [];
  final CarouselSliderController _Ccontroller = CarouselSliderController();

  List<String> imagepath = [
    'https://picsum.photos/id/237/400/300', // Dog
    'https://picsum.photos/id/238/400/300', // City
    'https://picsum.photos/id/239/400/300', // Mountains
    'https://picsum.photos/id/240/400/300', // Beach
    'https://picsum.photos/id/241/400/300', // Flowers
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedTasks();
  }

  Future<void> _loadSavedTasks() async {
    final loadedTasks = await loadTasks();
    setState(() {
      tasks = loadedTasks;
    });
  }

  Future<void> _addTask() async {
    String addtask = _controller.text.trim();
    _controller.clear();

    if (addtask.isNotEmpty) {
      setState(() {
        tasks.add(addtask);
      });
      await saveTasks(tasks);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber),
      home: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70,
          backgroundColor: Colors.green[700],
          foregroundColor: Colors.white,
          title: const Text("Task Manager"),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 350,
                    height: 180,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.green,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 200,
                          child: TextField(
                            controller: _controller,
                            decoration: const InputDecoration(
                              labelText: "Write a task",
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.greenAccent,
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.green),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(
                              onPressed: _addTask,
                              child: const Text("Add Task"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        TaskPage(tasks: tasks),
                                  ),
                                );

                                _loadSavedTasks();
                              },
                              child: const Text("Show Tasks"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // slidebar
                  Stack(
                    children: [
                      SizedBox(
                        height: 450,
                        width: double.infinity,
                        child: CarouselSlider(
                          carouselController: _Ccontroller,
                          items: imagepath.map((item) {
                            return Container(
                              margin: EdgeInsets.only(right: 10, left: 10),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black,
                                  width: 1,
                                ),
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color.fromARGB(114, 0, 0, 0),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),

                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Image.network(item, fit: BoxFit.cover),
                              ),
                            );``
                          }).toList(),
                          options: CarouselOptions(
                            viewportFraction: 0.7,
                            padEnds: true,
                            enlargeCenterPage: true,
                            autoPlayAnimationDuration: Duration(seconds: 2),
                            onPageChanged: (index, reason) => setState(() {
                              currentIndex = index;
                            }),
                            height: 300,
                            autoPlay: true,
                            scrollDirection: Axis.horizontal,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 200,
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 0,
                                right: 275,
                              ),
                              child: ElevatedButton(
                                onPressed: () {
                                  if(currentIndex>0){
                                    setState(() {
                                      currentIndex--;
                                    });
                                    _Ccontroller.previousPage(
                                      duration: Duration(milliseconds: 700),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                 
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: CircleBorder(),
                                  elevation: 8,
                                ),
                                child: Icon(Icons.navigate_before),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                if(currentIndex>0){
                                  setState(() {
                                   currentIndex++;
                                  });
                                }
                                _Ccontroller.nextPage(
                                  duration: Duration(milliseconds: 700),
                                  curve: Curves.easeInOut,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                shape: CircleBorder(),
                                elevation: 8,
                              ),
                              child: Icon(Icons.navigate_next),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: imagepath.map((url) {
                      int index = imagepath.indexOf(url);
                      return Container(
                        height: 8,
                        width: 8,
                        margin: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentIndex == index
                              ? Colors.green
                              : Colors.grey,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
