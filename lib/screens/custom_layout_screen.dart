
import 'package:assignment_2/widgets/my_button.dart';
import 'package:assignment_2/widgets/my_textformfield.dart';
import 'package:flutter/material.dart';

class CustomLayoutScreen extends StatefulWidget {
  const CustomLayoutScreen({super.key});

  @override
  State<CustomLayoutScreen> createState() => _CustomLayoutScreenState();
}

class _CustomLayoutScreenState extends State<CustomLayoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text(' Custom Layout Screen'),
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MyTextFormfield(onChanged: (value){
            setState(() {
              var name = value;
            });
          }
          , text: 'Enter your name'),
          MyButton(onPressed: (){}, text: 'Click Me')
        ],
        
      )

    );
  }
}