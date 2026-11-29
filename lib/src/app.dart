// Import flutter helper library
import 'package:flutter/material.dart';

// Goal: Refactoring stateless widget to statefull widget
// 1. Widget class
class App extends StatefulWidget {
  createState() {
    return AppState();
  }
}

// 2. Widget's State
// Create a class that will be our custom widget
// This class must extend the 'StatelessWidget' base class
class AppState extends State<App> {
  int counter = 0;

  void fetchImage() {
    setState(() {
      counter += 1;
    });
  }

  // Must define a 'build' method that returns
  // the widgets that *this* widget will show
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        body: Text('$counter'),
        floatingActionButton: FloatingActionButton(
          onPressed: fetchImage,
          child: Icon(Icons.add),
        ),
        appBar: AppBar(
          title: Text('Lets see some images'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
