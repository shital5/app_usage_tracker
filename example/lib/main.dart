import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:app_usage_tracker/app_usage_tracker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Map<String, int> usageData = {};
  final _appUsageTrackerPlugin = AppUsageTracker();
  final tracker = AppUsageTracker();
  Map<String, int> data = {};
  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  Future<void> initPlatformState() async {
    Map<String, int> result;

    try {
      final tracker = AppUsageTracker();
      result = await tracker.getTodayUsage();
    } on PlatformException catch (e) {
      result = {'error': -1};
      print("Error: ${e.message}");
    }

    if (!mounted) return;

    setState(() {
      usageData = result;
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('App Usage Tracker Example')),
        body: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                final result = await tracker.getTodayUsage();
                setState(() => data = result);
              },
              child: const Text("Fetch Usage"),
            ),
            Expanded(
              child: ListView(
                children: data.entries.map((e) {
                  return ListTile(
                    title: Text(e.key),
                    trailing: Text("${e.value} min"),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

