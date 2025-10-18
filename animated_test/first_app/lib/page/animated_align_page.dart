import 'package:flutter/material.dart';

class AnimatedAlignPage extends StatefulWidget {
  const AnimatedAlignPage({super.key});

  @override
  State<AnimatedAlignPage> createState() => _AnimatedAlignPageState();
}

class _AnimatedAlignPageState extends State<AnimatedAlignPage> {
  bool _isTop = true;

  void _togglePosition() {
    setState(() {
      _isTop = !_isTop;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Align")),
      body: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(seconds: 1),
            alignment: _isTop ? Alignment.topCenter : Alignment.bottomCenter,
            child: Container(width: 100, height: 100, color: Colors.red),
          ),
          Center(
            child: ElevatedButton(
              onPressed: _togglePosition,
              child: const Text('Move Box'),
            ),
          ),
        ],
      ),
    );
  }
}
