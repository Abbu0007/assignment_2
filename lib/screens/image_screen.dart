
import 'package:flutter/material.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image screen"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      backgroundColor: const Color.fromARGB(255, 241, 150, 143),
      body: SafeArea(
        child:SingleChildScrollView(
          child: Column(
            children: [
               Image.asset('assests/images/image2.jpg'),
               Image.network('https://wallpapercave.com/wp/wp6695327.jpg'),
               Image.asset('assests/images/image1.jpg'),
               Image.asset('assests/images/image2.jpg'),
               Image.network('https://wallpapercave.com/wp/wp6695327.jpg'),
               Image.asset('assests/images/image2.jpg'),
               Image.network('https://wallpapercave.com/wp/wp6695327.jpg'),

            ],
            
          ),
        ) 
      ),

    );
  }
}