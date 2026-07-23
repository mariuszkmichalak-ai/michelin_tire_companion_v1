 import 'package:flutter/material.dart';

import '../garage/garage_screen.dart';
import '../selector/tire_selector_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color michelinBlue = Color(0xFF003A70);
  static const Color michelinYellow = Color(0xFFFFD100);
  static const Color background = Color(0xFFF4F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [

            const SliverToBoxAdapter(
              child: _Header(),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 24),
            ),

            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: _HeroCard(),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 28),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: Text(
                  "Quick Actions",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: michelinBlue,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 18),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: 18,
                crossAxisSpacing: 18,
                childAspectRatio: 1.15,
                children: [

                  DashboardTile(
                    title: "Tire Selector",
                    subtitle: "Choose Michelin tires",
                    icon: Icons.search,
                    color: michelinBlue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TireSelectorScreen(),
                        ),
                      );
                    },
                  ),

                  DashboardTile(
                    title: "My Garage",
                    subtitle: "Saved vehicles",
                    icon: Icons.garage,
                    color: michelinYellow,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GarageScreen(),
                        ),
                      );
                    },
                  ),

                  DashboardTile(
                    title: "AI Scan",
                    subtitle: "Analyze tire",
                    icon: Icons.camera_alt,
                    color: michelinBlue,
                    onTap: () {},
                  ),

                  DashboardTile(
                    title: "Pressure",
                    subtitle: "Recommended PSI",
                    icon: Icons.air,
                    color: michelinYellow,
                    onTap: () {},
                  ),

                  DashboardTile(
                    title: "Dealers",
                    subtitle: "Find service",
                    icon: Icons.store,
                    color: michelinBlue,
                    onTap: () {},
                  ),

                  DashboardTile(
                    title: "History",
                    subtitle: "Vehicle reports",
                    icon: Icons.history,
                    color: michelinYellow,
                    onTap: () {},
                  ),

                ],
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 30),
            ),

            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: _StatisticsCard(),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 40),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      decoration: const BoxDecoration(
        color: HomeScreen.michelinBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
      ),
      child: Row(
        children: [

          Container(
            width: 62,
            height: 62,
            decoration: const BoxDecoration(
              color: HomeScreen.michelinYellow,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shield,
              color: HomeScreen.michelinBlue,
              size: 34,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [

                Text(
                  "MICHELIN",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Tire Companion",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.notifications_none,
            color: Colors.white,
            size: 30,
          ),

        ],
      ),
    );
  }
}
class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            HomeScreen.michelinBlue,
            Color(0xFF0B5AA6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [

          Text(
            "Welcome back",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),

          SizedBox(height: 8),

          Text(
            "Premium Tire Management",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),

          SizedBox(height: 14),

          Text(
            "Choose tires, inspect wear, manage your garage and receive Michelin recommendations in one place.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.5,
            ),
          ),

          SizedBox(height: 22),

        ],
      ),
    );
  }
}

class _StatisticsCard extends StatelessWidget {
  const _StatisticsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 18,
            offset: const Offset(0,8),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [

          _StatItem(
            value: "4",
            label: "Tires",
            icon: Icons.tire_repair,
          ),

          _StatItem(
            value: "1",
            label: "Vehicle",
            icon: Icons.directions_car,
          ),

          _StatItem(
            value: "94%",
            label: "Health",
            icon: Icons.health_and_safety,
          ),

        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {

  final String value;
  final String label;
  final IconData icon;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        Icon(
          icon,
          color: HomeScreen.michelinBlue,
          size: 30,
        ),

        const SizedBox(height:10),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: HomeScreen.michelinBlue,
          ),
        ),

        const SizedBox(height:4),

        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
          ),
        )

      ],
    );
  }
}

class DashboardTile extends StatelessWidget {

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardTile({

    super.key,

    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,

  });

  @override
  Widget build(BuildContext context) {

    return Card(

      elevation:4,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),

      child: InkWell(

        borderRadius: BorderRadius.circular(22),

        onTap:onTap,

        child: Padding(

          padding: const EdgeInsets.all(18),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Container(

                width:58,
                height:58,

                decoration: BoxDecoration(

                  color: color.withOpacity(.12),

                  borderRadius: BorderRadius.circular(18),

                ),

                child: Icon(
                  icon,
                  color: color,
                  size:30,
                ),

              ),

              const Spacer(),

              Text(

                title,

                style: const TextStyle(

                  fontSize:18,

                  fontWeight: FontWeight.bold,

                  color: HomeScreen.michelinBlue,

                ),

              ),

              const SizedBox(height:6),

              Text(

                subtitle,

                style: const TextStyle(

                  color: Colors.grey,

                  height:1.4,

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}
class _PlaceholderScreen extends StatelessWidget {
  final String title;
  final String description;

  const _PlaceholderScreen({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeScreen.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: HomeScreen.michelinBlue,
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: const BoxDecoration(
                  color: HomeScreen.michelinYellow,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.construction,
                  size: 44,
                  color: HomeScreen.michelinBlue,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: HomeScreen.michelinBlue,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: 220,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HomeScreen.michelinBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Back"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}