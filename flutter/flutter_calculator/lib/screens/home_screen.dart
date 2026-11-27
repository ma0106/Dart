import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
   
  const HomeScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          
        ),
        backgroundColor: Colors.black,
      ),
      body: GridView.count(
        crossAxisCount: 4,
        padding: const EdgeInsets.all(8),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        children: [
          ElevatedButton(onPressed: () {}, child: const Text('7')),
          ElevatedButton(onPressed: () {}, child: const Text('8')),
          ElevatedButton(onPressed: () {}, child: const Text('9')),
          ElevatedButton(onPressed: () {}, child: const Text('/')),

          ElevatedButton(onPressed: () {}, child: const Text('4')),
          ElevatedButton(onPressed: () {}, child: const Text('5')),
          ElevatedButton(onPressed: () {}, child: const Text('6')),
          ElevatedButton(onPressed: () {}, child: const Text('*')),

          ElevatedButton(onPressed: () {}, child: const Text('1')),
          ElevatedButton(onPressed: () {}, child: const Text('2')),
          ElevatedButton(onPressed: () {}, child: const Text('3')),
          ElevatedButton(onPressed: () {}, child: const Text('-')),

          ElevatedButton(onPressed: () {}, child: const Text('C')),
          ElevatedButton(onPressed: () {}, child: const Text('0')),
          ElevatedButton(onPressed: () {}, child: const Text('=')),
          ElevatedButton(onPressed: () {}, child: const Text('+')),
          // Agrega más botones aquí
        ],
      )
    );
  }
}