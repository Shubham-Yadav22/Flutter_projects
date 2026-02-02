import 'package:flutter/material.dart';

class StyleButton extends StatelessWidget {

  const StyleButton({ required this.answer, required this.onTap ,super.key});

  final String answer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style : ElevatedButton.styleFrom(
        padding : EdgeInsets.symmetric(horizontal: 40, vertical : 10),
        backgroundColor: const Color.fromARGB(255, 53, 31, 126),
        foregroundColor: Colors.white,
        shape : RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(42))
      ),
      child: Text(answer),
    );
  }
}
