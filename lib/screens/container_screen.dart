
import 'package:flutter/material.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Container screen"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      backgroundColor: const Color.fromARGB(255, 234, 215, 154),
      body: SafeArea(
        // child: Center(
        //   child: Container(
        //   width: 200,
        //   height: 200,
        //   alignment: Alignment.center,
        //          child: const Text('I am a container'),
        //   decoration: BoxDecoration(
        //     shape: BoxShape.circle,
        //      color: Colors.amberAccent,
        //      border: Border.all(
        //       color: Colors.blue,
        //       width: 5,
        //      )
        //   ),
        //         ),
        // )
            child: Center(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                alignment: Alignment.centerRight,
                child: const Text('Hello',
                style: TextStyle(fontSize: 80),),
              ),
            ),
        ),
    );
  }
}