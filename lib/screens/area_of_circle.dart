import 'package:flutter/material.dart';

class AreaOfCircleScreen extends StatefulWidget {
  const AreaOfCircleScreen({super.key});

  @override
  State<AreaOfCircleScreen> createState() => _AreaOfCircleScreenState();
}

class _AreaOfCircleScreenState extends State<AreaOfCircleScreen> {
  final TextEditingController radiusController=TextEditingController(text:'6');
  double area=0;
  final _areaKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area Of Circle"),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Padding(padding: EdgeInsets.all(5),
      child: Form(
        key: _areaKey,
        child: Column(
          children: [
            TextFormField(
              keyboardType: TextInputType.number,
              controller: radiusController,
              decoration: InputDecoration(
                labelText: "Enter radius",
                hintText:"e.g 6",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(0.0)),
                ),
                
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueAccent),
                ), 
              ),
               validator: (value){
                    if(value==null || value.isEmpty){
                      return "Please enter the first number";
                    }return null;
                  },
            ),
            SizedBox(height:25),
            SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                  if(_areaKey.currentState!.validate()){
                    setState(() {
                      int radius = int.parse(radiusController.text);
                      area= 3.14*radius*radius;
                    });
                  }
                }, child: Text("Calculate")),
              ),
                SizedBox(height: 11),
              Text("Area of Circle : $area "),
          ],
        ),
      ),),
      
    );
  }
}