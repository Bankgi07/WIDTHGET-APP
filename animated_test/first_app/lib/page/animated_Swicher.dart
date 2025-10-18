import 'package:flutter/material.dart';

class AnimatedSwitcherPage extends StatefulWidget {
  const AnimatedSwitcherPage({super.key});

  @override
  State<AnimatedSwitcherPage> createState() => _AnimatedSwitcherPageState();
}

class _AnimatedSwitcherPageState extends State<AnimatedSwitcherPage> {
  bool _isFirst = true;

  void _switchWidget() {
    setState(() {
      _isFirst = !_isFirst;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Switcher")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(seconds: 1),
              child: _isFirst
                  ? Container(
                      key: const ValueKey(1),
                      width: 100,
                      height: 100,
                      color: Colors.orange,
                    )
                  : Container(
                      key: const ValueKey(2),
                      width: 100,
                      height: 100,
                      color: Colors.blue,
                    ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _switchWidget,
              child: const Text('Switch Widget'),
            ),
          ],
        ),
      ),
    );
  }
}
