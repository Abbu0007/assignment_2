import 'package:flutter/material.dart';

class RichTextScreen extends StatefulWidget {
  const RichTextScreen({super.key});

  @override
  State<RichTextScreen> createState() => _RichTextScreenState();
}

class _RichTextScreenState extends State<RichTextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title:RichText(text: const TextSpan(
          text: 'R',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
            fontSize: 50,
          ),
          children: <TextSpan>[
            TextSpan(
              text: 'ich',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: '  Text',
              style: TextStyle(
                color: Colors.amber,
                fontSize: 20,
              ),
            ),
            TextSpan(   
              text: '  Screen',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.amber,
                fontSize: 20,
              ),
              
            )
          ]))
        
      ),
    );
  }
}