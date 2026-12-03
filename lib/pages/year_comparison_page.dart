
import 'package:flutter/material.dart';

class YearComparisonPage extends StatefulWidget {
  const YearComparisonPage({super.key});

  @override
  State<YearComparisonPage> createState() =>
      _YearComparisonPageState();
}

class _YearComparisonPageState extends State<YearComparisonPage> {
  String selectedCrop = 'Tomato';

  final List<String> crops = [
    'Tomato',
    'Onion',
    'Potato',
    'Banana',
    'Paddy',
    'Coconut',
  ];

  // Sample data only - not actual historical market prices.
  final Map<String, Map<String, int>> priceData = {
    'Tomato': {'2025': 1800, '2026': 2200},
    'Onion': {'2025': 2700, '2026': 3000},
    'Potato': {'2025': 2100, '2026': 2400},
    'Banana': {'2025': 2800, '2026': 3200},
    'Paddy': {'2025': 2000, '2026': 2300},
    'Coconut': {'2025': 1900, '2026': 2100},
  };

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
    final data = priceData[selectedCrop]!;
    final price2025 = data['2025']!;
    final price2026 = data['2026']!;
    final difference = price2026 - price2025;
    final percentage = price2025 == 0
        ? 0.0
        : (difference / price2025) * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yearly Price Comparison'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '2025 vs 2026 Crop Prices',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Compare sample crop prices between two years.',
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
                      'Demo data only. These values are illustrative '
                      'sample prices, not verified historical market prices.',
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

            Center(
              child: Text(
                '${cropEmoji(selectedCrop)} $selectedCrop',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _yearCard('2025', price2025),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _yearCard('2026', price2026),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              color: difference >= 0
                  ? Colors.green.shade50
                  : Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Text(
                      'Price Difference',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${difference >= 0 ? '+' : '-'}₹${difference.abs()}',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: difference >= 0
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${percentage >= 0 ? '+' : ''}${percentage.toStringAsFixed(1)}% compared with 2025',
                    ),
                    const SizedBox(height: 8),
                    Text(
                      difference > 0
                          ? 'Sample price increased in 2026.'
                          : difference < 0
                              ? 'Sample price decreased in 2026.'
                              : 'No sample price change.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _yearCard(String year, int price) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              year,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '₹$price',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Per quintal',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
