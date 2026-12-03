
import 'package:flutter/material.dart';

class PriceHistoryPage extends StatefulWidget {
  const PriceHistoryPage({super.key});

  @override
  State<PriceHistoryPage> createState() => _PriceHistoryPageState();
}

class _PriceHistoryPageState extends State<PriceHistoryPage> {
  String selectedCrop = 'Tomato';

  final List<String> crops = [
    'Tomato',
    'Onion',
    'Potato',
    'Banana',
    'Paddy',
    'Coconut',
  ];

  // Illustrative monthly demo prices per quintal.
  // These are not verified historical market prices.
  final Map<String, List<int>> history = {
    'Tomato': [1800, 2000, 1900, 2200, 2400, 2100],
    'Onion': [2500, 2600, 2800, 2700, 3000, 3200],
    'Potato': [2000, 2100, 2200, 2300, 2400, 2500],
    'Banana': [2400, 2600, 2800, 2900, 3100, 3200],
    'Paddy': [2000, 2050, 2100, 2200, 2250, 2300],
    'Coconut': [1800, 1900, 1950, 2000, 2050, 2100],
  };

  final List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
  ];

  String cropEmoji(String crop) {
    switch (crop) {
      case 'Tomato':
        return '🍅';
      case 'Onion':
        return '🧅';
      case 'Potato':
        return '🥔';
      case 'Banana':
        return '🍌';
      case 'Paddy':
        return '🌾';
      case 'Coconut':
        return '🥥';
      default:
        return '🌱';
    }
  }

  @override
  Widget build(BuildContext context) {
    final values = history[selectedCrop]!;

    final highest = values.reduce((a, b) => a > b ? a : b);
    final lowest = values.reduce((a, b) => a < b ? a : b);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Price History & Trends'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Crop Price History',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'View monthly sample price changes.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.deepOrange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Demo data only. Monthly values are illustrative '
                      'and are not verified historical market prices.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Select Crop',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              initialValue: selectedCrop,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.grass),
              ),
              items: crops.map((crop) {
                return DropdownMenuItem<String>(
                  value: crop,
                  child: Text('${cropEmoji(crop)}  $crop'),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedCrop = value;
                  });
                }
              },
            ),

            const SizedBox(height: 24),

            Text(
              '${cropEmoji(selectedCrop)} $selectedCrop - Monthly Prices',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Monthly Price Trend',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    SizedBox(
                      height: 190,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(values.length, (index) {
                          final maxValue = highest == 0 ? 1 : highest;
                          final barHeight =
                              (values[index] / maxValue) * 125;

                          return Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '₹${values[index]}',
                                  style: const TextStyle(fontSize: 10),
                                ),
                                const SizedBox(height: 5),
                                Container(
                                  height: barHeight,
                                  width: 25,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF43A047),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  months[index],
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),

                    const SizedBox(height: 12),
                    const Text(
                      'Price per quintal (₹)',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    'Highest Price',
                    '₹$highest',
                    Icons.trending_up,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _summaryCard(
                    'Lowest Price',
                    '₹$lowest',
                    Icons.trending_down,
                    Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Monthly Price Details',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            ...List.generate(values.length, (index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green.shade50,
                    child: Text(months[index]),
                  ),
                  title: Text('${months[index]} 2026'),
                  trailing: Text(
                    '₹${values[index]}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(
    String title,
    String amount,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 6),
            Text(
              amount,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
