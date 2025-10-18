import 'package:flutter/material.dart';

class AnimatedPaddingPage extends StatefulWidget {
  const AnimatedPaddingPage({super.key});

  @override
  State<AnimatedPaddingPage> createState() => _AnimatedPaddingPageState();
}

class _AnimatedPaddingPageState extends State<AnimatedPaddingPage> {
  double _padding = 10;

  void _increasePadding() {
    setState(() {
      _padding = _padding == 50 ? 10 : 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Padding")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedPadding(
              duration: const Duration(seconds: 1),
              padding: EdgeInsets.all(_padding),
              child: Container(width: 200, height: 200, color: Colors.green),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _increasePadding,
              child: const Text('Change Padding'),
            ),
          ],
        ),
      ),
    );
  }
}
