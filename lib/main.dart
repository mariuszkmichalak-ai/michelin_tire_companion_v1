import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/tire_selector_screen.dart';
import 'widgets/menu_card.dart';

void main() {
  runApp(const MichelinApp());
}

class MichelinApp extends StatelessWidget {
  const MichelinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Michelin Tire Companion',
      theme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Michelin Tire Companion",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 3.6,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            MenuCard(
              icon: Icons.search,
              title: "Dobierz oponę",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TireSelectorScreen(),
                  ),
                );
              },
            ),
            const MenuCard(
              icon: Icons.speed,
              title: "Ciśnienie",
            ),
            const MenuCard(
              icon: Icons.straighten,
              title: "Kalkulator rozmiaru",
            ),
            const MenuCard(
              icon: Icons.camera_alt,
              title: "Skanuj oponę",
            ),
            const MenuCard(
              icon: Icons.history,
              title: "Historia",
            ),
            const MenuCard(
              icon: Icons.settings,
              title: "Ustawienia",
            ),
          ],
        ),
      ),
    );
  }
}