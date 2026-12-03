
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<String> favoriteCrops = [];
  bool isLoading = true;

  final Map<String, String> cropEmojis = {
    'Tomato': '🍅',
    'Onion': '🧅',
    'Paddy': '🌾',
    'Potato': '🥔',
    'Coconut': '🥥',
  };

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCrops = prefs.getStringList('favorite_crops') ?? [];

    if (!mounted) return;

    setState(() {
      favoriteCrops = savedCrops;
      isLoading = false;
    });
  }

  Future<void> removeFavorite(String crop) async {
    final prefs = await SharedPreferences.getInstance();

    favoriteCrops.remove(crop);

    await prefs.setStringList(
      'favorite_crops',
      favoriteCrops,
    );

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$crop removed from favorites'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F3),
      appBar: AppBar(
        title: const Text('Favorite Crops'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : favoriteCrops.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 65,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'No favorite crops yet!',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text('Add crops to your favorites.'),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: favoriteCrops.length,
                  itemBuilder: (context, index) {
                    final crop = favoriteCrops[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              const Color(0xFFE8F5E9),
                          child: Text(
                            cropEmojis[crop] ?? '🌱',
                            style: const TextStyle(
                              fontSize: 24,
                            ),
                          ),
                        ),
                        title: Text(
                          crop,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                          onPressed: () => removeFavorite(crop),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
