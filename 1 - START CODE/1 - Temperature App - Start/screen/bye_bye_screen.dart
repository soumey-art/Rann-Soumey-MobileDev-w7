import 'package:flutter/material.dart';

class ByeByeScreen extends StatelessWidget {
  const ByeByeScreen({super.key, required this.onRestart});

  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.all(10),
            child: Icon(Icons.waving_hand, size: 120, color: Colors.white),
          ),
          const Text(
            'See you next time',
            style: TextStyle(color: Colors.white, fontSize: 50),
          ),
          const SizedBox(height: 30),

          ElevatedButton(onPressed: onRestart, child: const Text("Restart")),
        ],
      ),
    );
  }
}
