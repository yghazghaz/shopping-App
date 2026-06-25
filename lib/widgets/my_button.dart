import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onTap;
  final String bText;
  final Color? color;
  const MyButton({
    super.key,
    required this.onTap,
    required this.bText,
    this.color = Colors.blueAccent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(Colors.blueAccent),
        ),
        onPressed: onTap,
        child: Text(bText, style: TextStyle(color: Colors.white, fontSize: 18)),
      ),
    );
  }
}
