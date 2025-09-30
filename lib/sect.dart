import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClipRect with Spacing',
      home: Scaffold(
        appBar: AppBar(
          title: Text('ClipRect with Spacing'),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
               
              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: 0.5,
                  child: Image.asset('assets/image1.png'),
                ),
              ),

            //the gap
              SizedBox(height: 20),

              
              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: 0.5,
                  child: Image.asset('assets/image2.png'),
                ),
              ),

              
              SizedBox(height: 20),


              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: 0.5,
                  child: Image.asset('assets/image3.png'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
