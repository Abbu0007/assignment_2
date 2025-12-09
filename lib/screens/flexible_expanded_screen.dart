
import 'package:assignment_2/common/my_snackbar.dart';
import 'package:flutter/material.dart';

class FlexibleExpandedScreen extends StatefulWidget {
  const FlexibleExpandedScreen({super.key});

  @override
  State<FlexibleExpandedScreen> createState() => _FlexibleExpandedScreenState();
}

class _FlexibleExpandedScreenState extends State<FlexibleExpandedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flexible Expanded screen"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Column(
        children: [
           Flexible(
            flex: 2,
             child: GestureDetector(
              onTap: ()=> showMySnackBar(context: context,
               message: "Clicked 1 time"),
               child: Container(
                alignment: Alignment.center,
                color: Colors.teal,
               child: const Text('Container 1'),
               width: double.infinity,
               ),
             ),
           ),
           Flexible(
              flex: 3,
             child: GestureDetector(
              onTap: () => showMySnackBar(context: context,
               message: "Clicked 1 time",
               color: Colors.blueAccent
               ),
               child: Container(
                alignment: Alignment.center,
                color: Colors.tealAccent,
               child:  const Text('Container 2'),
               width: double.infinity,
               ),
             ),
           )
        ],
      ),
    );
  }
}