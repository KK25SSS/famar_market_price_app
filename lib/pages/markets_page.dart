import 'package:flutter/material.dart';

class MarketsPage extends StatelessWidget {
  const MarketsPage({super.key});

  final List<Map<String, String>> markets = const [
    {
      'name': 'Dindigul Uzhavar Sandhai',
      'location': 'Dindigul',
      'status': 'Open Today',
    },
    {
      'name': 'Dindigul Wholesale Market',
      'location': 'Dindigul',
      'status': 'Open Today',
    },
    {
      'name': 'Oddanchatram Vegetable Market',
      'location': 'Oddanchatram',
      'status': 'Open Today',
    },
    {
      'name': 'Oddanchatram New Vegetable Market',
      'location': 'Oddanchatram',
      'status': 'Open Today',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nearby Markets',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: markets.length,
        itemBuilder: (context, index) {
          final market = markets[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.store,
                  color: Color(0xFF2E7D32),
                  size: 28,
                ),
              ),
              title: Text(
                market['name']!,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${market['location']} • ${market['status']}',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: Color(0xFF2E7D32),
              ),
            ),
          );
        },
      ),
    );
  }
}