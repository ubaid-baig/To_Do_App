import 'package:flutter/material.dart';
class Example extends StatelessWidget {
  const Example({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
      ),
      body: Container(
        color: Colors.amber,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Morning"),
            Text("Evening"),
            Text("Night")
          ],
        ),
      ),
    );
  }
}
