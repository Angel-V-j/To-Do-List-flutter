import 'package:flutter/material.dart';
import 'models/task.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Task App', home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [
    Task("Go for grocery shopping", "Buy milk, bread, and eggs"),
    Task("Study", "Review notes for the exam"),
    Task("Go for a run", "30-minute jog in the park"),
    Task("Read a book", "Finish reading 'Meditations'"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To Do List"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Your Tasks",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: Key(tasks[index].name),
                  onDismissed: (direction) {
                    setState(() {
                      tasks.removeAt(index);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Task '${tasks[index].name}' deleted"),
                      ),
                    );
                  },
                  background: Container(color: Colors.red),
                  child: Card(
                    color: tasks[index].isCompleted
                        ? Colors.greenAccent
                        : Colors.white,
                    child: ListTile(
                      title: Text(
                        tasks[index].name,
                        style: TextStyle(
                          decoration: tasks[index].isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          tasks[index].isCompleted
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                        ),
                        onPressed: () {
                          setState(() {
                            tasks[index].isCompleted =
                                !tasks[index].isCompleted;
                          });
                        },
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailScreen(task: tasks[index]),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Color(0xFFFFFFFF),
        child: Icon(Icons.add),
      ),
    );
  }

  void _addTask() {
    String newTask = "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add New Task"),
          content: TextField(
            onChanged: (value) {
              newTask = value;
            },
            decoration: InputDecoration(hintText: "Enter a new task"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel", style: TextStyle(color: Colors.blueAccent)),
            ),
            TextButton(
              onPressed: () {
                if (newTask.trim().isEmpty) return;

                setState(() {
                  tasks.add(Task(newTask, "No details provided"));
                });

                Navigator.pop(context);
                _addDetails(context, tasks.last);
              },
              child: Text("Add", style: TextStyle(color: Colors.blueAccent)),
            ),
          ],
        );
      },
    );
  }

  void _addDetails(BuildContext context, Task task) {
    String newDetails = "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Details"),
          content: TextField(
            onChanged: (value) {
              newDetails = value;
            },
            decoration: InputDecoration(hintText: "Enter details for the task"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Skip", style: TextStyle(color: Colors.blueAccent)),
            ),
            TextButton(
              onPressed: () {
                if (newDetails.trim().isEmpty) return;

                setState(() {
                  task.details = newDetails;
                });

                Navigator.pop(context);
              },
              child: Text("Save", style: TextStyle(color: Colors.blueAccent)),
            ),
          ],
        );
      },
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String task;
  final String detail;

  DetailScreen({required Task task}) : task = task.name, detail = task.details;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail"), backgroundColor: Colors.blueAccent),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              task,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  detail,
                  style: TextStyle(fontSize: 22),
                  textAlign: TextAlign.left,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
