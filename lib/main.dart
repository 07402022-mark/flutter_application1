
import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
}

// SCREEN 1: FUTURE
Future<List<String>> getProducts() async {
  await Future.delayed(const Duration(seconds: 2));

  return [
    'Laptop',
    'Mouse',
    'Keyboard',
    'Monitor',
    'Headphones',
  ];
}

// SCREEN 2: STREAM
Stream<int> getNumbers() async* {
  int number = 0;

  while (true) {
    await Future.delayed(const Duration(seconds: 5));
    number++;
    yield number;
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int page = 0;

  late Future<List<String>> products;
  late Stream<int> numbers;

  @override
  void initState() {
    super.initState();
    products = getProducts();
    numbers = getNumbers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Future and Stream'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: page == 0
          ? FutureBuilder<List<String>>(
              future: products,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return ListView(
                  children: snapshot.data!
                      .map((item) => ListTile(
                            leading: const Icon(Icons.shopping_bag),
                            title: Text(item),
                          ))
                      .toList(),
                );
              },
            )
          : StreamBuilder<int>(
              stream: numbers,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return Center(
                  child: Text(
                    'Number: ${snapshot.data}',
                    style: const TextStyle(fontSize: 30),
                  ),
                );
              },
            ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (value) {
          setState(() {
            page = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.list),
            label: 'Future',
          ),
          NavigationDestination(
            icon: Icon(Icons.refresh),
            label: 'Stream',
          ),
        ],
      ),
    );
  }
}
