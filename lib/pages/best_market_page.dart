
import 'package:flutter/material.dart';

class BestMarketPage extends StatefulWidget {
  const BestMarketPage({super.key});

  @override
  State<BestMarketPage> createState() => _BestMarketPageState();
}

class _BestMarketPageState extends State<BestMarketPage> {
  String selectedCrop = 'Tomato';

  final List<String> crops = [
    'Tomato',
    'Onion',
    'Potato',
    'Banana',
    'Paddy',
    'Coconut',
  ];

  // Demo prices per quintal, not live market prices.
  final List<Map<String, String>> marketPrices = [
    {
      'market': 'Dindigul Market',
      'crop': 'Tomato',
      'price': '2200',
    },
    {
      'market': 'Oddanchatram Market',
      'crop': 'Tomato',
      'price': '2600',
    },
    {
      'market': 'Dindigul Market',
      'crop': 'Onion',
      'price': '3000',
    },
    {
      'market': 'Oddanchatram Market',
      'crop': 'Onion',
      'price': '2800',
    },
    {
      'market': 'Dindigul Market',
      'crop': 'Potato',
      'price': '2400',
    },
    {
      'market': 'Palani Market',
      'crop': 'Potato',
      'price': '2600',
    },
    {
      'market': 'Oddanchatram Market',
      'crop': 'Banana',
      'price': '3200',
    },
    {
      'market': 'Palani Market',
      'crop': 'Banana',
      'price': '3000',
    },
    {
      'market': 'Palani Market',
      'crop': 'Paddy',
      'price': '2300',
    },
    {
      'market': 'Dindigul Market',
      'crop': 'Paddy',
      'price': '2200',
    },
    {
      'market': 'Palani Market',
      'crop': 'Coconut',
      'price': '2100',
    },
    {
      'market': 'Dindigul Market',
      'crop': 'Coconut',
      'price': '2300',
    },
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
    final selectedPrices = marketPrices
        .where((item) => item['crop'] == selectedCrop)
        .toList();

    selectedPrices.sort((a, b) {
      final priceA = int.tryParse(a['price'] ?? '0') ?? 0;
      final priceB = int.tryParse(b['price'] ?? '0') ?? 0;
      return priceB.compareTo(priceA);
    });

    final bestMarket =
        selectedPrices.isNotEmpty ? selectedPrices.first : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Best Market Suggestion'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find the Best Market',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select a crop to compare sample market prices.',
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
                      'Demo data only. Suggestions use sample prices, '
                      'not live market rates. Travel cost and quality '
                      'are not included.',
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

            if (bestMarket != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.green.shade300),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.emoji_events,
                      color: Colors.green,
                      size: 42,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Best Sample Price',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      bestMarket['market'] ?? '',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E7D32),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${cropEmoji(selectedCrop)} $selectedCrop',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '₹${bestMarket['price']} / quintal',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Market Price Ranking',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              ...selectedPrices.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: index == 0
                          ? Colors.green.shade100
                          : Colors.grey.shade200,
                      child: Text('${index + 1}'),
                    ),
                    title: Text(
                      item['market'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      index == 0 ? 'Highest sample price' : 'Sample price',
                    ),
                    trailing: Text(
                      '₹${item['price']}',
                      style: const TextStyle(
                        color: Color(0xFF2E7D32),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
