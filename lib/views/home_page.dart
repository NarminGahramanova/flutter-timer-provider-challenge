
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/timer_provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Timer_periodic', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Text(
              'Second: ',
              style: TextStyle(fontSize: 25, color: Colors.green),
            ),Text(
              '${context.watch<TimerProvider>().seconds}',
              style: TextStyle(fontSize: 25, color: Colors.green),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: .spaceEvenly,
        children: [
          SizedBox(
            height: 80,
            width: 80,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FloatingActionButton(
                onPressed: () {
                  context.read<TimerProvider>().startTime();
                },
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('START'),
              ),
            ),
          ),
          SizedBox(
            height: 80,
            width: 80,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FloatingActionButton(
                onPressed: () {
                  context.read<TimerProvider>().stoptTime();
                },
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('STOP'),
              ),
            ),
          ),
          SizedBox(
            height: 80,
            width: 80,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FloatingActionButton(
                onPressed: () {
                  context.read<TimerProvider>().resetTime();
                },
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('RESET'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
