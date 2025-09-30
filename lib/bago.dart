import 'package:flutter/material.dart';
import 'package:untitled/exper.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Variable Widget
  String textValue = "Hello, Flutter!";

  // Function to change textValue
  void changeText() {
    setState(() {
      textValue = "Pressed the button!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Widgets Demo'),
      ),
      body: Column(
        children: [
          // Expanded Widget: Takes up available space
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text(
                'Expanded widget',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),

          // Variable Widget: Text that changes based on a variable
          Text(
            textValue,
            style: TextStyle(fontSize: 24),
          ),

          // Function Widget: Button to change text
          ElevatedButton(
            onPressed: changeText,
            child: Text('Change Text'),
          ),

          // Another Expanded Widget
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.green,
              alignment: Alignment.center,
              child: Text(
                'Expanded widget',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),

          // Navigation Button: To navigate to firstscreen
          ElevatedButton(
            onPressed: () {
              // Navigate to firstscreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => firstscreen()),
              );
            },
            child: Text('Go to First Screen'),
          ),
        ],
      ),
    );
  }
}
