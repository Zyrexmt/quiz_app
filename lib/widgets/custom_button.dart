import 'package:flutter/material.dart';
import 'package:quizz_app/core/colors.dart';

class CustomButton extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;

  const CustomButton({super.key, required this.texto, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: corPrincipal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal:   24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12)
        ),
      ),
      child: Text(texto),
    );
  }
}
