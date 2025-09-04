import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 'Inicio', true),
            _buildNavItem(Icons.list_alt, 'Movimientos', false),
            const SizedBox(width: 40), // Espacio para el botón central
            _buildNavItem(Icons.payment, 'Pagos', false),
            _buildNavItem(Icons.person, 'Perfil', false),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String text, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFF2D5B7E) : Colors.grey,
          size: 28,
        ),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? const Color(0xFF2D5B7E) : Colors.grey,
          ),
        ),
      ],
    );
  }
}
