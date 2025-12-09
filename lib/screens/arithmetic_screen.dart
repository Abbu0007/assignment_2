import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  final TextEditingController firstController =TextEditingController(text: '1');
  final TextEditingController secondController =TextEditingController(text: '2');
  int result =0;
  int subst=0;
  int multi=0;
  double divi=0;

  final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithmetic Operations"),
         backgroundColor: Colors.cyan,
        ),
        body: Padding(
          padding: EdgeInsets.all(8),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: firstController,
                  decoration: InputDecoration(
                    labelText: "Enter first number",
                    hintText: "e.g 8",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "Please enter the first number";
                    }return null;
                  },
                ),
                SizedBox(height: 8),
                 TextFormField(
                  keyboardType: TextInputType.number,
                  controller: secondController,
                  decoration: InputDecoration(
                    labelText: "Enter second number",
                    hintText: "e.g 24",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "Please enter the second number";
                    }return null;
                  },
                ),
                SizedBox(height: 8),
                SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                  if(_formKey.currentState!.validate()){ 
                    setState(() {
                      int first= int.parse(firstController.text);
                      int second= int.parse(secondController.text);
                      result = first+second;
                    });
                  }
                  
                }, child: Text("SUM")),
              ),
                SizedBox(height: 8),
              Text("Sum : $result"),
              SizedBox(height: 8),
                SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                   if(_formKey.currentState!.validate()){ 
                    setState(() {
                      int first= int.parse(firstController.text);
                      int second= int.parse(secondController.text);
                      subst = first-second;
                    });
                  }
                }, child: Text("Substract")),
              ),
                SizedBox(height: 8),
              Text("Difference : $subst"),
              SizedBox(height: 8),
                SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                  if(_formKey.currentState!.validate()){ 
                    setState(() {
                      int first= int.parse(firstController.text);
                      int second= int.parse(secondController.text);
                      multi= first*second;
                    });
                  }
                }, child: Text("Multiply")),
              ),
                SizedBox(height: 8),
              Text("Multiplied : $multi"),
              SizedBox(height: 8),
                SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                   if(_formKey.currentState!.validate()){ 
                    setState(() {
                      int first= int.parse(firstController.text);
                      int second= int.parse(secondController.text);
                      divi = first/second;
                    });
                  }
                }, child: Text("Divide")),
              ),
                SizedBox(height: 8),
              Text("Division : $divi"),
              ],
            ),
          ),),
      );
  }
}

    