import 'package:flutter/material.dart';

class AnimatedPositionedPage extends StatefulWidget {
  const AnimatedPositionedPage({super.key});

  @override
  State<AnimatedPositionedPage> createState() => _AnimatedPositionedPageState();
}

class _AnimatedPositionedPageState extends State<AnimatedPositionedPage> {
  bool _isLeft = true;

  void _moveBox() {
    setState(() {
      _isLeft = !_isLeft;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Positioned")),
      body: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(seconds: 1),
            left: _isLeft ? 500 : 100,
            top: 100,
            child: Container(width: 100, height: 100, color: Colors.blueAccent),
          ),
          Center(
            child: ElevatedButton(
              onPressed: _moveBox,
              child: const Text('Move Box'),
            ),
          ),
        ],
      ),
    );
  }
}
