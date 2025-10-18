import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traffic Light App',
      home: const TrafficLightPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TrafficLightPage extends StatefulWidget {
  const TrafficLightPage({super.key});

  @override
  State<TrafficLightPage> createState() => _TrafficLightPageState();
}

class _TrafficLightPageState extends State<TrafficLightPage> {
  int _currentLight = 0; // 0 = แดง, 1 = เหลือง, 2 = เขียว

  void _nextLight() {
    setState(() {
      _currentLight = (_currentLight + 1) % 3; // วน 0 → 1 → 2 → 0
    });
  }

  double _getOpacity(int lightIndex) {
    return _currentLight == lightIndex ? 1.0 : 0.3;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('สัญญาณไฟจราจร')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ไฟแดง
            AnimatedOpacity(
              duration: const Duration(seconds: 1),
              opacity: _getOpacity(0),
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ไฟเหลือง
            AnimatedOpacity(
              duration: const Duration(seconds: 1),
              opacity: _getOpacity(1),
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.yellow,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ไฟเขียว
            AnimatedOpacity(
              duration: const Duration(seconds: 1),
              opacity: _getOpacity(2),
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: _nextLight,
              child: const Text('เปลี่ยนไฟ'),
              
            ),
          ],
        ),
      ),
    );
  }
}
