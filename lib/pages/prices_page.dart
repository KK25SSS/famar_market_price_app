
import 'package:flutter/material.dart';

class PricesPage extends StatefulWidget {
  const PricesPage({super.key});

  @override
  State<PricesPage> createState() => _PricesPageState();
}

class _PricesPageState extends State<PricesPage> {
  final List<Map<String, String>> prices = [
    {
      'market': 'Dindigul Market',
      'crop': 'Tomato',
      'variety': 'Local',
      'min': '1800',
      'max': '2500',
      'modal': '2200',
    },
    {
      'market': 'Oddanchatram Market',
      'crop': 'Tomato',
      'variety': 'Hybrid',
      'min': '2000',
      'max': '3000',
      'modal': '2600',
    },
    {
      'market': 'Dindigul Market',
      'crop': 'Onion',
      'variety': 'Small Onion',
      'min': '2500',
      'max': '3500',
      'modal': '3000',
    },
    {
      'market': 'Dindigul Market',
      'crop': 'Potato',
      'variety': 'Local',
      'min': '2000',
      'max': '2800',
      'modal': '2400',
    },
    {
      'market': 'Oddanchatram Market',
      'crop': 'Banana',
      'variety': 'Nendran',
      'min': '2500',
      'max': '4000',
      'modal': '3200',
    },
    {
      'market': 'Palani Market',
      'crop': 'Paddy',
      'variety': 'Common',
      'min': '2100',
      'max': '2600',
      'modal': '2300',
    },
    {
      'market': 'Palani Market',
      'crop': 'Coconut',
      'variety': 'Mature',
      'min': '1800',
      'max': '2400',
      'modal': '2100',
    },
  ];

  String selectedCrop = 'Tomato';

  final List<String> cropNames = [
    'Tomato',
    'Onion',
    'Potato',
    'Banana',
    'Paddy',
    'Coconut',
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
    final selectedPrices = prices
        .where((price) => price['crop'] == selectedCrop)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Crop Prices',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Market Price Comparison',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Compare crop prices in different markets.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),

            Container(
              width: double.infinity,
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
                      'Demo data only. These are sample prices, '
                      'not live market or government prices.',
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
              items: cropNames.map((crop) {
                return DropdownMenuItem(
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

            const SizedBox(height: 20),

            Text(
              '${cropEmoji(selectedCrop)}  $selectedCrop - Market Comparison',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (selectedPrices.isEmpty)
              const Text('No sample price available for this crop.')
            else
              ...selectedPrices.map(_comparisonCard),

            const SizedBox(height: 20),

            const Text(
              'All Market Prices',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            ...prices.map(_priceCard),
          ],
        ),
      ),
    );
  }

  Widget _comparisonCard(Map<String, String> price) {
    final modal = int.tryParse(price['modal'] ?? '0') ?? 0;
    final highest = prices
        .where((item) => item['crop'] == selectedCrop)
        .map((item) => int.tryParse(item['modal'] ?? '0') ?? 0)
        .fold<int>(0, (a, b) => a > b ? a : b);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green.shade50,
          child: const Icon(Icons.store, color: Colors.green),
        ),
        title: Text(
          price['market'] ?? '',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Min: ₹${price['min']}  |  Max: ₹${price['max']}',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '₹$modal',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            if (modal == highest)
              const Text(
                'Highest',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 11,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _priceCard(Map<String, String> price) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Text(
          cropEmoji(price['crop'] ?? ''),
          style: const TextStyle(fontSize: 27),
        ),
        title: Text(
          '${price['crop']} - ${price['market']}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Variety: ${price['variety']}\n'
          'Min: ₹${price['min']} | Max: ₹${price['max']} per quintal',
        ),
        isThreeLine: true,
        trailing: Text(
          '₹${price['modal']}',
          style: const TextStyle(
            color: Color(0xFF2E7D32),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
