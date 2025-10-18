import 'package:flutter/material.dart';
import 'home_screen.dart'; //ต้องอิมพอร์ต HomeScreen ด้วยถ้าจะใช้
import 'page/animated_opacity_page.dart';
import 'page/animated_container_page.dart';
import 'page/animated_align_page.dart';
import 'page/animated_padding_page.dart';
import 'page/trafficlight_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Themed App',
      
      debugShowCheckedModeBanner: false,

      // ✅ ใส่ธีมที่คุณอยากใช้ตรงนี้
      theme: ThemeData(
        primarySwatch: Colors.red,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
        ),
      ),

      // ✅ ถ้าอยากรองรับ Dark Mode:
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.dark, // หรือ ThemeMode.light, ThemeMode.dark

      home: const HomeScreen(),
      // home: const TrafficLightPage(), เรียกใช้ Traffic Light
      

    );
  }
}
