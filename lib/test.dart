

import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {

  int count = 0;

  // Increase counter
  void increment() {
    setState(() {
      count++;
    });
  }

  // Decrease counter
  void decrement() {
    setState(() {
      if (count > 0) {
        count--;
      }
    });
  }

  // Reset counter
  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(

        appBar: AppBar(
          title: const Text("Counter App"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Your Counter Value",
                style: TextStyle(fontSize: 22),
              ),

              const SizedBox(height: 20),

              Text(
                "$count",
                style: const TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  ElevatedButton(
                    onPressed: decrement,
                    child: const Icon(Icons.remove),
                  ),

                  const SizedBox(width: 20),

                  ElevatedButton(
                    onPressed: reset,
                    child: const Text("Reset"),
                  ),

                  const SizedBox(width: 20),

                  ElevatedButton(
                    onPressed: increment,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: increment,
          child: const Icon(Icons.add),
        ),

      ),
    );
  }
}