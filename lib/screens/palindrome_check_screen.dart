import 'package:flutter/material.dart';

class PalindromeCheckScreen extends StatefulWidget {
  const PalindromeCheckScreen({super.key});

  @override
  State<PalindromeCheckScreen> createState() => _PalindromeCheckScreenState();
}

class _PalindromeCheckScreenState extends State<PalindromeCheckScreen> {
  String input = '';
  String result = '';

  bool isPalindrome(int number) {
    String str = number.toString();
    String reversed = str.split('').reversed.join('');
    return str == reversed;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Palindrome Checker"),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                setState(() {
                  input = value;
                });
              },
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter a number",
                hintText: "e.g 121",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    int? number = int.tryParse(input);
                    if (number != null && isPalindrome(number)) {
                      result = "$number is a palindrome!";
                    } else {
                      result = "$number is not a palindrome.";
                    }
                  });
                },
                child: Text("Check Palindrome"),
              ),
            ),
            SizedBox(height: 11),
            Text(result),
          ],
        ),
      ),
    );
  }
}
