import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _text = '';
  double _c1 = -1, _c2 = -1, _v2 = -1;
  String image = 'assets/image1.jpg';

  void updateC1(String c1) {
    if (c1.trim() == '') {
      _c1 = -1;
    } else {
      _c1 = double.parse(c1);
    }
  }

  void updateC2(String c2) {
    if (c2.trim() == '') {
      _c2 = -1;
    } else {
      _c2 = double.parse(c2);
    }
  }

  void updateV2(String v2) {
    if (v2.trim() == '') {
      _v2 = -1;
    } else {
      _v2 = double.parse(v2);
    }
  }

  void updateText() {
    setState(() {
      if (_c1 <= 0 || _c2 <= 0 || _v2 <= 0) {
        _text = 'Please enter valid values';
      } else if (_c2 > _c1) {
        _text = 'Desired concentration is too high';
      } else {
        double v1 = (_c2 * _v2) / _c1;
        double diluent = _v2 - v1;
        _text = 'Stock: $v1 mL\nDiluent: $diluent mL';
      }
      count = (count + 1) % images.length;
      image = images[count];
    });
  }

  List<String> images = [
    'assets/image1.jpg',
    'assets/image2.jpg',
    'assets/image3.jpg',
    'assets/image4.jpg',
  ];
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dilution Calculator'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              Text('Dilution Calculator', style: TextStyle(fontSize: 24)),
              SizedBox(height: 20),
              MyTextField(f: updateC1, hint: 'Stock concentration'),
              SizedBox(height: 20),
              MyTextField(f: updateC2, hint: 'Desired concentration'),
              SizedBox(height: 20),
              MyTextField(f: updateV2, hint: 'Final volume (mL)'),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  updateText();
                },
                child: Text('Calculate'),
              ),
              SizedBox(height: 20),
              Text(_text, style: TextStyle(fontSize: 18)),
              SizedBox(height: 20),
              Image.asset(image, width: 150, height: 150),
            ],
          ),
        ),
      ),
    );
  }
}

class MyTextField extends StatelessWidget {
  final Function(String) f;
  final String hint;

  const MyTextField({super.key, required this.f, required this.hint});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 50,
      child: TextField(
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        style: TextStyle(fontSize: 18),
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: hint,
        ),
        onChanged: (text) {
          f(text);
        },
      ),
    );
  }
}
