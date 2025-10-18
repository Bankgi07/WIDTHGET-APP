import 'package:flutter/material.dart';
import 'page/animated_opacity_page.dart';
import 'page/animated_container_page.dart';
import 'page/animated_align_page.dart';
import 'page/animated_padding_page.dart';
import 'page/animated_positioned_page.dart';
import 'page/animated_Swicher.dart';
import 'page/trafficlight_app.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Animation And Widgets")),
      body: ListView(
        children: [
          ListTile(
            title: const Text("AnimatedOpacity"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AnimatedOpacityPage()),
              );
            },
          ),
          ListTile(
            title: const Text("AnimatedContainer"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AnimatedContainerPage(),
                ),
              );
            },
          ),
          ListTile(
            title: const Text("AnimatedAlign"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AnimatedAlignPage()),
              );
            },
          ),
          ListTile(
            title: const Text("AnimatedPadding"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AnimatedPaddingPage()),
              );
            },
          ),
          ListTile(
            title: const Text("AnimatedPositioned"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AnimatedPositionedPage(),
                ),
              );
            },
          ),
          ListTile(
            title: const Text("AnimatedSwitcher"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AnimatedSwitcherPage()),
              );
            },
          ),
          ListTile(
            title: const Text("🚦 Traffic Light"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TrafficLightPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
