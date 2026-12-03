
import 'package:flutter/material.dart';

class SellingCalculatorPage extends StatefulWidget {
  const SellingCalculatorPage({super.key});

  @override
  State<SellingCalculatorPage> createState() =>
      _SellingCalculatorPageState();
}

class _SellingCalculatorPageState
    extends State<SellingCalculatorPage> {
  final TextEditingController quantityController =
      TextEditingController();

  final TextEditingController priceController =
      TextEditingController();

  String selectedCrop = 'Tomato';

  final List<String> crops = [
    'Tomato',
    'Onion',
    'Potato',
    'Banana',
    'Paddy',
    'Coconut',
  ];

  double totalAmount = 0;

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

  void calculateAmount() {
    final quantity =
        double.tryParse(quantityController.text.trim());
    final price =
        double.tryParse(priceController.text.trim());

    if (quantity == null ||
        price == null ||
        quantity <= 0 ||
        price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter valid quantity and price.'),
        ),
      );
      return;
    }

    setState(() {
      totalAmount = quantity * price;
    });
  }

  void clearCalculator() {
    setState(() {
      quantityController.clear();
      priceController.clear();
      totalAmount = 0;
    });
  }

  @override
  void dispose() {
    quantityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selling Value Calculator'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Calculate Your Selling Value',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter your crop quantity and selling price.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.calculate, color: Colors.green),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Total Amount = Quantity × Price per kg',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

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
                    totalAmount = 0;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Quantity (kg)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                hintText: 'Example: 100',
                prefixIcon: const Icon(Icons.scale),
                suffixText: 'kg',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (_) {
                setState(() {
                  totalAmount = 0;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Selling Price per kg (₹)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                hintText: 'Example: 25',
                prefixIcon: const Icon(Icons.currency_rupee),
                suffixText: 'per kg',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (_) {
                setState(() {
                  totalAmount = 0;
                });
              },
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: calculateAmount,
                icon: const Icon(Icons.calculate),
                label: const Text('Calculate Amount'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: clearCalculator,
                icon: const Icon(Icons.refresh),
                label: const Text('Clear'),
              ),
            ),

            const SizedBox(height: 24),

            if (totalAmount > 0)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.green.shade300),
                ),
                child: Column(
                  children: [
                    Text(
                      '${cropEmoji(selectedCrop)} $selectedCrop',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Estimated Selling Value',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '₹${totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${quantityController.text} kg × '
                      '₹${priceController.text} per kg',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
