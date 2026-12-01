import 'package:flutter/material.dart';

class AvatarScreen extends StatelessWidget {
   
  const AvatarScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Circle Avatar'),
        actions:[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              child: Text('MA'),
            ),
          )
        ]
      ),
      body: Center(
         child: CircleAvatar(
          maxRadius: 150,
          backgroundImage: NetworkImage('https://i.pinimg.com/474x/49/c5/a8/49c5a8a63fbcbad0218d4e023bd0b184.jpg'),
          ),
      ),
    );
  }
}