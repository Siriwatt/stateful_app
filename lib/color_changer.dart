import 'dart:math';

import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  late Color _currentColor = Colors.teal;
  final List<Color> _colors = [Colors.red, Colors.green, Colors.yellow, Colors.purple];
  final Random _random = Random();

  @override
  void initState(){
    super.initState();
    _currentColor = Colors.tealAccent;
  }

  void _changeColor(){
    setState(() {
     _currentColor = _colors[_random.nextInt(_colors.length)];
   });
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        color: _currentColor,
        alignment: Alignment.center,
        child: Center(child: Text('Tap Me')),
      ),
    );
  }
}