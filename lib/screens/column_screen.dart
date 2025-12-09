

import 'package:flutter/material.dart';

class ColumnScreen extends StatefulWidget {
  const ColumnScreen({super.key});

  @override
  State<ColumnScreen> createState() => _ColumnScreenState();
}

class _ColumnScreenState extends State<ColumnScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Column screen"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      // body: Container(
      //   color: Colors.amberAccent,
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: const[
      //       Icon(Icons.star,size: 50),
      //       Column(
      //       mainAxisAlignment: MainAxisAlignment.end,
      //         children:[
      //           Icon(Icons.star,size: 50),
      //           Icon(Icons.star,size: 50),
      //           Icon(Icons.star,size: 50),
      //         ],
      //       ),
      //       Column(
      //       mainAxisAlignment: MainAxisAlignment.end,
      //         children:[
      //           Icon(Icons.star,size: 50),
      //           Icon(Icons.star,size: 50),
      //         ],
      //       )
      //     ],
          
      //   ),
      // ),
      body: Container(
        width: double.infinity,
        color: Colors.amberAccent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextButton(onPressed: (){}, child: const Text ('Button 1')),
            ElevatedButton(onPressed: (){}, child: const Text ('Button 2')),
            OutlinedButton(onPressed: (){}, child: const Text ('Button 3')),
          ],
        ),
      ),
      );
    
    
  }
}