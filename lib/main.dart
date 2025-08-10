import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white, // White app bar like in image
          elevation: 0, // Remove shadow
          title: Text(
            "Column and Row Layout",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Row 1: Three boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildBox(Colors.red, "1", 60, 60),
                  buildBox(Colors.green, "2", 60, 60),
                  buildBox(Colors.blue, "3", 60, 60),
                ],
              ),

              SizedBox(height: 30), // space between rows

              // Row 2: Large container
              Container(
                height: 60, // smaller height
                width: double.infinity,
                color: Colors.orange,
                child: Center(
                  child: Text(
                    "Large Container",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),

              SizedBox(height: 30), // space between rows

              // Row 3: Left and Right buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildBox(Colors.purple, "Left", 80, 40),
                  buildBox(Colors.teal, "Right", 80, 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable box widget
  Widget buildBox(Color color, String text, double w, double h) {
    return Container(
      width: w,
      height: h,
      color: color,
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}