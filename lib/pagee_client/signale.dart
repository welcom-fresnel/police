import 'package:flutter/material.dart';

class SignalePage extends StatefulWidget {
  const SignalePage({super.key});

  @override
  State<SignalePage> createState() => _SignalePageState();
}

class _SignalePageState extends State<SignalePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          margin: const EdgeInsets.only(top: 100),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                'Signaler un danger',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              // Partie spéciale formulaire
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}