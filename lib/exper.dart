import 'package:flutter/material.dart';
import 'package:untitled/bago.dart';


class firstscreen extends StatelessWidget {
  const firstscreen({super.key});

  // Build Row Tabs
  buildRowTabs() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      buildicontab(Icons.kitchen, 'PREP', '25 mins'),
      const SizedBox(width: 15),
      buildicontab(Icons.timer, 'COOK', '1 hr'),
      const SizedBox(width: 15),
      buildicontab(Icons.kitchen, 'FEEDS', '4-6'),
      const SizedBox(width: 15),
    ],
  );

  // For the icon tab
  Widget buildicontab(IconData icon, String label, String time) {
    return Column(
      children: [
        Icon(icon, size: 30),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(time),
      ],
    );
  }

  // Description text
  final String description = 'Pavlova is a meringue-based dessert named after the Russian ballerina '
      'Annua Pavlova. Pavlova features a crisp crust and soft, light inside,'
      ' topped with fruit and whipped cream.';

  // Build column with image and description
  buildcolumn() => Column(
    children: [
      Image.asset("assets/pavlova.png"),
      const SizedBox(height: 10),
      const Text(
        'Strawberry Pavlova',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 10),
      Container(
        margin: const EdgeInsets.all(15),
        child: Text(
          description,
          textAlign: TextAlign.justify,
          style: const TextStyle(fontSize: 19),
        ),
      ),
    ],
  );



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          buildRowTabs(), // Call the row tabs function
          const SizedBox(height: 20),
          buildcolumn(), // Call the column function for the description and image
          ElevatedButton(
            onPressed: () {
              // Navigate to HomeScreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            child: Text('Go to Home Screen'),
          ),
        ],
      ),
    );
  }
}
