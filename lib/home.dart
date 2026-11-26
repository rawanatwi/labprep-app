import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('LabPrep'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            MyTextWidget(text: 'Welcome to LabPrep'),
            SizedBox(height: 20),
            MyTextWidget(text: 'Laboratory Dilution Calculator'),
            SizedBox(height: 20),
            MyTextWidget(text: 'C1 × V1 = C2 × V2'),
          ],
        ),
      ),
    );
  }
}

class MyTextWidget extends StatelessWidget {
  final String text;

  const MyTextWidget({
    required this.text,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 22, color: Colors.teal),
    );
  }
}