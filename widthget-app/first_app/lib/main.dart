import 'package:flutter/material.dart';
import 'profile_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     home: Scaffold(
    backgroundColor: Colors.orange.shade100,
    appBar: AppBar(title: const   Text('Custom Profile card'), backgroundColor:Colors.brown),
   
    
    body: Center(
      child: ProfileCard(name: 'Thammatorn Likhitviwatkul'
      , position: 'Student', email: 'LIKHITVIWATKUL_T@SU.AC.TH', phoneNumber: '0955425724',
       imageUrl: 'https://scontent.fbkk7-3.fna.fbcdn.net/v/t39.30808-6/434849892_1665857507553456_3101234256597815623_n.jpg?_nc_cat=103&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeGPgPtpkjbwLBks1G32mOO6Q2Rf78dea8NDZF_vx15rw07V0LNstjX8DhpRIsMWjThvSqQWrkMjzR9jfbqCtaNs&_nc_ohc=vqR-vYKARZoQ7kNvwFUKKN-&_nc_oc=AdmvRPFq6Nu_cufaGcucGGdwtYR3DgFHQA96D3iuwO95NpkeX7OK2TcKyaqeOKTO3EM&_nc_zt=23&_nc_ht=scontent.fbkk7-3.fna&_nc_gid=kfmjCkOASQOgq88kaQjF2w&oh=00_AfdKBFviu2o9EWZErwY_mBHbsyrY2mT8AvcLrOx0i5Z7Mw&oe=68F8DC51'),

    ),

     ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

 

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
     
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
