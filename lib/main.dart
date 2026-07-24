import 'package:flutter/material.dart';
import 'package:police_urgence/pagee_client/client.dart';
import 'package:police_urgence/pagee_client/application.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Police Urgence',
      theme: ThemeData(
        // primarySwatch: const Color.fromARGB(137, 16, 16, 16),
        scaffoldBackgroundColor: const Color.fromARGB(221, 82, 80, 80)
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ClientPage(),
        '/application': (context) => const Application(),
      },
    );
  }
}