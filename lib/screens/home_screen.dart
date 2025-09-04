import 'package:flutter/material.dart';
import '../widgets/balance_card.dart';
import '../widgets/action_button.dart';
import '../widgets/service_card.dart';
import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D5B7E),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Buenas tardes',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              'Jhamil Calixto',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BalanceCard(),
            const SizedBox(height: 20),
            const Text(
              'Cargar a Yasta',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D5B7E),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ActionButton(
                  icon: Icons.add_circle_outline,
                  text: 'Recargar',
                  color: const Color(0xFF2D5B7E),
                  onPressed: () {},
                ),
                ActionButton(
                  icon: Icons.arrow_circle_down,
                  text: 'Retirar',
                  color: const Color(0xFF2D5B7E),
                  onPressed: () {},
                ),
                ActionButton(
                  icon: Icons.send,
                  text: 'Enviar',
                  color: const Color(0xFF2D5B7E),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'QR',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D5B7E),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ActionButton(
                  icon: Icons.qr_code_scanner,
                  text: 'Cobrar QR',
                  color: const Color(0xFF2D5B7E),
                  onPressed: () {},
                ),
                ActionButton(
                  icon: Icons.qr_code_2,
                  text: 'Pagar QR',
                  color: const Color(0xFF2D5B7E),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Recargas y compra de paquetes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D5B7E),
              ),
            ),
            const SizedBox(height: 10),
            const SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ServiceCard(
                    title: 'Nuevo',
                    icon: Icons.sim_card,
                    color: Color(0xFF4CAF50),
                  ),
                  SizedBox(width: 10),
                  ServiceCard(
                    title: 'entel',
                    icon: Icons.phone_android,
                    color: Color(0xFF2196F3),
                  ),
                  SizedBox(width: 10),
                  ServiceCard(
                    title: 'tigō',
                    icon: Icons.phonelink_ring,
                    color: Color(0xFFFF9800),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
