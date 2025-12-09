import 'package:assignment_2/screens/area_of_circle.dart';
import 'package:assignment_2/screens/arithmetic_screen.dart';
import 'package:assignment_2/screens/column_screen.dart';
import 'package:assignment_2/screens/container_screen.dart';
import 'package:assignment_2/screens/custom_layout_screen.dart';
import 'package:assignment_2/screens/flexible_expanded_screen.dart';
import 'package:assignment_2/screens/flutter_layout_screen.dart';
import 'package:assignment_2/screens/image_screen.dart';
import 'package:assignment_2/screens/palindrome_check_screen.dart';
import 'package:assignment_2/screens/rich_text_screen.dart';
import 'package:assignment_2/screens/simple_interest_screen.dart';
import 'package:flutter/material.dart';



class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          children: [
            SizedBox(width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AreaOfCircleScreen(),
                    ),
                  );
                },
                child: Text("Area of Circle"),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PalindromeCheckScreen(),
                  ),
                );
              },
              child: Text("Palindrome Checker"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ArithmeticScreen(),
                  ),
                );
              },
              child: Text("Arithmetic Operations"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to Simple Interest Calculator screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SimpleInterestScreen(),
                  ),
                );
              },
              child: Text("Simple Interest Calculator"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RichTextScreen(),
                  ),
                );
              },
              child: Text("Rich Text Screen"),
            ),
             SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FlutterLayoutScreen(),
                  ),
                );
              },
              child: Text("Flutter Layout Screen"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ColumnScreen(),
                  ),
                );
              },
              child: Text("Column Screen"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ContainerScreen(),
                  ),
                );
              },
              child: Text("Container Screen"),
            ),
              SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ImageScreen()
                  ),
                );
              },
              child: Text("Image Screen"),
            ),
              SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FlexibleExpandedScreen()
                  ),
                );
              },
              child: Text("Flexible Expanded Screen"),
            ),
              SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomLayoutScreen()
                  ),
                );
              },
              child: Text("Custom Layout Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
