import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  double princ =0;
  double rate =0;
  double time =0;
  double simple=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(text: const TextSpan(
          text: 'Calculate',
          style: TextStyle(
            color: Colors.black,
            fontSize: 30,
          ),
          children: <TextSpan>[
            TextSpan(
              text: 'Simple',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
            TextSpan(   
              text: 'Interest',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
              
            )
          ]))
        
      ),
      body: Padding(padding: EdgeInsets.all(11),
      child: Column(
        children: [
          TextField(
            onChanged: (value){
                  princ=double.parse(value);
                },
            decoration: InputDecoration(
              labelText: "Enter Principle",
              hintText: "e.g 20000",
              border: OutlineInputBorder()
    
            ),
          ),
          SizedBox(height: 11),
          TextField(
            onChanged: (value){
                  time=double.parse(value);
                },
            decoration: InputDecoration(
              labelText: "Enter Time",
              hintText: "e.g 2",
              border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 11),
          TextField(
            onChanged: (value){
                  rate=double.parse(value);
                },
            decoration: InputDecoration(
              labelText: "Enter Rate",
              hintText: "e.g 5.75",
              border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 11),
          SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () {
                setState(() {
                  simple=(princ*time*rate)/100;
                });
              }, child: Text("Calculate")),
            ),
              SizedBox(height: 11),
            Text("Simple Interest : $simple "),
        ],
      ),
      ),
    );
  }
}