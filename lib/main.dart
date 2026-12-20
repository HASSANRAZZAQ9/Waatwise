import 'screens/appliances_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const WattWiseApp());
}

class WattWiseApp extends StatelessWidget {
  const WattWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WattWise',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F5B),
        ),
      ),
      home: const WattWiseHome(),
    );
  }
}

class WattWiseHome extends StatefulWidget {
  const WattWiseHome({super.key});

  @override
  State<WattWiseHome> createState() => _WattWiseHomeState();
}

class _WattWiseHomeState extends State<WattWiseHome> {
  int selectedIndex = 0;

  final List<String> pageTitles = [
    'Dashboard',
    'Appliances',
    'Forecast',
    'Alerts',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            const Icon(
              Icons.bolt,
              color: Color(0xFF087F5B),
              size: 30,
            ),
            const SizedBox(width: 8),
            const Text(
              'WattWise',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF087F5B),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),

body: selectedIndex == 0
    ? const DashboardPage()
    : selectedIndex == 1
        ? const AppliancesScreen()
        : PlaceholderPage(title: pageTitles[selectedIndex]),

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.electrical_services_outlined),
            label: 'Appliances',
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            label: 'Forecast',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_active_outlined),
            label: 'Alerts',
          ),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Smart Energy Management',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            'Monitor your household electricity usage.',
            style: TextStyle(color: Colors.grey.shade600),
          ),

          const SizedBox(height: 20),

          // Total energy card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF087F5B),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Energy Consumption',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  '120.249 kWh',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                const Row(
                  children: [
                    Icon(
                      Icons.bolt,
                      color: Colors.white,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Processed dataset energy',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Cost and model cards
          Row(
            children: [
              Expanded(
                child: MetricCard(
                  title: 'Estimated Cost',
                  value: 'PKR 24.05',
                  icon: Icons.currency_exchange,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MetricCard(
                  title: 'Forecast Model',
                  value: 'XGBoost',
                  icon: Icons.auto_graph,
                  color: Colors.blue,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Text(
            'Top Energy Consumers',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const ApplianceTile(
            name: 'Furnace 2',
            energy: '19.15 kWh',
            percentage: 0.85,
          ),

          const ApplianceTile(
            name: 'Furnace 1',
            energy: '13.89 kWh',
            percentage: 0.65,
          ),

          const ApplianceTile(
            name: 'Home Office',
            energy: '11.38 kWh',
            percentage: 0.53,
          ),

          const ApplianceTile(
            name: 'Fridge',
            energy: '8.90 kWh',
            percentage: 0.42,
          ),

          const ApplianceTile(
            name: 'Barn',
            energy: '8.19 kWh',
            percentage: 0.38,
          ),

          const SizedBox(height: 20),

          // Model performance
          const Text(
            'Model Performance',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                PerformanceRow(
                  title: 'MAE',
                  value: '0.22693 kW',
                ),
                Divider(),
                PerformanceRow(
                  title: 'RMSE',
                  value: '0.34536 kW',
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class ApplianceTile extends StatelessWidget {
  final String name;
  final String energy;
  final double percentage;

  const ApplianceTile({
    super.key,
    required this.name,
    required this.energy,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                energy,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          LinearProgressIndicator(
            value: percentage,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.grey.shade200,
            color: const Color(0xFF087F5B),
          ),
        ],
      ),
    );
  }
}

class PerformanceRow extends StatelessWidget {
  final String title;
  final String value;

  const PerformanceRow({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.construction,
            size: 55,
            color: Color(0xFF087F5B),
          ),
          const SizedBox(height: 15),
          Text(
            '$title Page',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('We will build this feature next.'),
        ],
      ),
    );
  }
}
