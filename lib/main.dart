import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Task {
  String name;
  String status;
  Task(this.name, this.status);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Task Tracker',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final task = settings.arguments as Task;
          return MaterialPageRoute(
            builder: (context) => TaskDetailScreen(task: task),
          );
        }
        if (settings.name == '/status') {
          final task = settings.arguments as Task;
          return MaterialPageRoute(
            builder: (context) => MarkStatusScreen(task: task),
          );
        }
        return null;
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [
    Task("Buy groceries", "Pending"),
    Task("Submit report", "Complete"),
  ];

  void openAddTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddTaskScreen()),
    );

    if (result != null) {
      setState(() {
        tasks.add(Task(result, "Pending"));
      });
    }
  }

  void openDetail(Task task) {
    Navigator.pushNamed(context, '/detail', arguments: task);
  }

  void openMarkStatus(Task task) async {
    final result = await Navigator.pushNamed(
      context,
      '/status',
      arguments: task,
    );

    if (result != null) {
      setState(() {
        task.status = result as String;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mini Task Tracker')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return ListTile(
            title: Text(task.name),
            subtitle: Text('Status: ${task.status}'),
            onTap: () => openDetail(task),
            trailing: IconButton(
              icon: Icon(Icons.edit),
              onPressed: () => openMarkStatus(task),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openAddTask,
        child: Icon(Icons.add),
      ),
    );
  }
}

class AddTaskScreen extends StatelessWidget {
  final List<String> presetTasks = [
    "Buy groceries",
    "Submit report",
    "Call client",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Task')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: presetTasks.map((task) {
          return Padding(
            padding: EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context, task);
              },
              child: Text(task),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class TaskDetailScreen extends StatelessWidget {
  final Task task;
  TaskDetailScreen({required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Detail')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Task Name: ${task.name}', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text('Status: ${task.status}', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}

class MarkStatusScreen extends StatelessWidget {
  final Task task;
  MarkStatusScreen({required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mark Status')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(task.name, style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, "Pending"),
              child: Text("Mark Pending"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, "Complete"),
              child: Text("Mark Complete"),
            ),
          ],
        ),
      ),
    );
  }
}