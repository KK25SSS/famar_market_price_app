
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'prices_page.dart';
import 'favorites_page.dart';
import 'profile_page.dart';
import 'markets_page.dart';

class Market {
  final String name;
  final double latitude;
  final double longitude;

  Market({
    required this.name,
    required this.latitude,
    required this.longitude,
  });
}

final List<Market> dindigulMarkets = [
  Market(
    name: 'Dindigul Uzhavar Sandhai',
    latitude: 10.3740014,
    longitude: 77.9924787,
  ),
  Market(
    name: 'Dindigul Wholesale Market',
    latitude: 10.3721879,
    longitude: 77.9541993,
  ),
  Market(
    name: 'Oddanchatram Vegetable Market',
    latitude: 10.48851,
    longitude: 77.75048,
  ),
  Market(
    name: 'Oddanchatram New Vegetable Market',
    latitude: 10.51724,
    longitude: 77.74095,
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController =
      TextEditingController();

  final List<Map<String, String>> cropPrices = [
    {
      'emoji': '🍅',
      'crop': 'Tomato',
      'price': '₹40 / kg',
      'change': 'Sample price',
    },
    {
      'emoji': '🧅',
      'crop': 'Onion',
      'price': '₹32 / kg',
      'change': 'Sample price',
    },
    {
      'emoji': '🌾',
      'crop': 'Paddy',
      'price': '₹2,300 / quintal',
      'change': 'Sample price',
    },
    {
      'emoji': '🥔',
      'crop': 'Potato',
      'price': '₹28 / kg',
      'change': 'Sample price',
    },
    {
      'emoji': '🥥',
      'crop': 'Coconut',
      'price': '₹35 / piece',
      'change': 'Sample price',
    },
  ];

  String searchText = '';
  Set<String> favoriteCrops = {};
  bool favoritesLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favorite_crops') ?? [];

    if (!mounted) return;

    setState(() {
      favoriteCrops = saved.toSet();
      favoritesLoaded = true;
    });
  }

  Future<void> _toggleFavorite(String crop) async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      if (favoriteCrops.contains(crop)) {
        favoriteCrops.remove(crop);
      } else {
        favoriteCrops.add(crop);
      }
    });

    await prefs.setStringList(
      'favorite_crops',
      favoriteCrops.toList(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          favoriteCrops.contains(crop)
              ? '$crop added to favorites'
              : '$crop removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _openFavoritesPage() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FavoritesPage(),
      ),
    );

    _loadFavorites();
  }

  void _openPricesPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PricesPage(),
      ),
    );
  }
  void _openMarketsPage() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const MarketsPage(),
    ),
  );
}

  void _openProfilePage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfilePage(),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<Position> _getCurrentLocation() async {
    final serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('Location service is disabled.');
    }

    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied.');
    }

    return Geolocator.getCurrentPosition();
  }

  Future<void> _showNearbyMarkets() async {
    try {
      final position = await _getCurrentLocation();

      final nearbyMarkets = dindigulMarkets.map((market) {
        final distance = Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          market.latitude,
          market.longitude,
        );

        return {
          'name': market.name,
          'distance': distance,
        };
      }).toList();

      nearbyMarkets.sort(
        (a, b) => (a['distance'] as double)
            .compareTo(b['distance'] as double),
      );

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Nearby Dindigul Markets'),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: nearbyMarkets.map((market) {
                  final distance =
                      market['distance'] as double;

                  return ListTile(
                    leading: const Icon(
                      Icons.store,
                      color: Color(0xFF2E7D32),
                    ),
                    title: Text(market['name'] as String),
                    subtitle: Text(
                      '${(distance / 1000).toStringAsFixed(1)} km away',
                    ),
                  );
                }).toList(),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.pop(dialogContext),
                child: const Text('Close'),
              ),
            ],
          );
        },
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredCrops = cropPrices.where((crop) {
      return crop['crop']!
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F3),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, Farmer 👋',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Check crop prices',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications coming soon!'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchText = value.trim();
                  });
                },
                decoration: InputDecoration(
                  icon: const Icon(Icons.search),
                  hintText: 'Search crop...',
                  border: InputBorder.none,
                  suffixIcon: searchText.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            searchController.clear();
                            setState(() {
                              searchText = '';
                            });
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2E7D32),
                    Color(0xFF66BB6A),
                  ],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🌾 Market Update',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Check crop prices\nand nearby markets.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Demo prices for project demonstration',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Text(
              searchText.isEmpty
                  ? 'Today’s Market Prices'
                  : 'Search Results',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            if (filteredCrops.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 45,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 8),
                      Text('No matching crops found'),
                    ],
                  ),
                ),
              )
            else
              ...List.generate(
                (filteredCrops.length / 2).ceil(),
                (index) {
                  final firstIndex = index * 2;
                  final secondIndex = firstIndex + 1;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: _cropCard(
                            filteredCrops[firstIndex],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: secondIndex < filteredCrops.length
                              ? _cropCard(
                                  filteredCrops[secondIndex],
                                )
                              : const SizedBox(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Nearby Markets',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
               Row(
  children: [
    TextButton(
      onPressed: _openMarketsPage,
      child: const Text('View All'),
    ),
    TextButton(
      onPressed: _showNearbyMarkets,
      child: const Text('Find Nearby'),
    ),
  ],
),
              ],
            ),
            const SizedBox(height: 8),
            _marketCard(
              'Dindigul Uzhavar Sandhai',
              'Dindigul',
            ),
            const SizedBox(height: 12),
            _marketCard(
              'Dindigul Wholesale Market',
              'Dindigul',
            ),
            const SizedBox(height: 25),
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: _openPricesPage,
                  child: _quickAction(
                    Icons.bar_chart,
                    'All Prices',
                  ),
                ),
                GestureDetector(
                  onTap: _openFavoritesPage,
                  child: _quickAction(
                    Icons.favorite,
                    'Favorites',
                  ),
                ),
                GestureDetector(
                  onTap: _openProfilePage,
                  child: _quickAction(
                    Icons.person,
                    'Profile',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            _openPricesPage();
          } else if (index == 2) {
            _openFavoritesPage();
          } else if (index == 3) {
            _openProfilePage();
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Prices',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _cropCard(Map<String, String> crop) {
    final cropName = crop['crop']!;
    final isFavorite = favoriteCrops.contains(cropName);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                crop['emoji']!,
                style: const TextStyle(fontSize: 30),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: favoritesLoaded
                    ? () => _toggleFavorite(cropName)
                    : null,
                icon: Icon(
                  isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            cropName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            crop['price']!,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            crop['change']!,
            style: const TextStyle(
              color: Colors.deepOrange,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _marketCard(String name, String location) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Text('📍', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  location,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String title) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 28),
        ),
        const SizedBox(height: 7),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
