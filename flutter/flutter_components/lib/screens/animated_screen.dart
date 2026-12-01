import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedScreen extends StatefulWidget {
   
  const AnimatedScreen({Key? key}) : super(key: key);

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {
  double _width = 50;
  double _height = 50;
  Color _color = Colors.blue;
  BorderRadiusGeometry _borderRadius = BorderRadius.circular(10);
  Random _random = Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Container'),
      ),
      body: Center(
         child: Container(
          height: _height,
          width: _width,
          decoration: BoxDecoration(
            borderRadius: _borderRadius,
            color: _color,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.play_arrow, size: 30),
        onPressed: (){
          _width = _random.nextInt(300).toDouble() + 70;
          _height = _random.nextInt(300).toDouble() + 70;
          _color = Color.fromRGBO(
            _random.nextInt(256), 
            _random.nextInt(256), 
            _random.nextInt(256), 
            1
          );
          _borderRadius = BorderRadius.circular(_random.nextDouble() * 50);
          setState(() {
            
          });
        },
        ),
    );
  }
}