
import 'package:flutter/material.dart';

class AppliancesScreen extends StatelessWidget {
  const AppliancesScreen({super.key});

  // Consumption values from our WattWise analysis
  final List<Map<String, dynamic>> appliances = const [
    {'name': 'Furnace 2', 'energy': 19.15, 'icon': Icons.fireplace},
    {'name': 'Furnace 1', 'energy': 13.89, 'icon': Icons.fireplace},
    {'name': 'Home Office', 'energy': 11.38, 'icon': Icons.computer},
    {'name': 'Fridge', 'energy': 8.90, 'icon': Icons.kitchen},
    {'name': 'Barn', 'energy': 8.19, 'icon': Icons.warehouse},
  ];

  @override
  Widget build(BuildContext context) {
    double highestEnergy = appliances[0]['energy'];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F6),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Appliance Analysis',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Understand which appliances consume more energy.',
              style: TextStyle(color: Colors.grey.shade600),
            ),

            const SizedBox(height: 22),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF087F5B),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Highest Energy Consumer',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Furnace 2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    '19.15 kWh',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Consumption Ranking',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ...appliances.asMap().entries.map((entry) {
              int index = entry.key;
              var appliance = entry.value;

              double energy = appliance['energy'];

              return Container(
                margin: const EdgeInsets.only(bottom: 13),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              const Color(0xFFE2F3EC),
                          child: Icon(
                            appliance['icon'],
                            color: const Color(0xFF087F5B),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${index + 1}. ${appliance['name']}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${energy.toStringAsFixed(2)} kWh',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    LinearProgressIndicator(
                      value: energy / highestEnergy,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(10),
                      backgroundColor: Colors.grey.shade200,
                      color: const Color(0xFF087F5B),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 15),

            const Text(
              'These values represent the processed dataset, '
              'not live appliance readings.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
