import 'package:flutter/material.dart';

class NavButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onPressed;

  const NavButton(
    this.label, {
    this.selected = false,
    this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ), // Ajusta el padding si es necesario
          backgroundColor:
              selected
                  ? Colors.lightBlue.withAlpha((0.5 * 255).round())
                  : Colors.transparent, // Corrección aplicada
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              4,
            ), // Opcional: bordes redondeados
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white70,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
