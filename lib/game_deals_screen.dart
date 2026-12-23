import 'package:flutter/material.dart';
import 'api_service.dart';
class GameDealsScreen extends StatefulWidget {
  const GameDealsScreen({super.key});
  @override
  State<GameDealsScreen> createState() =>
      _GameDealsScreenState();
}
class _GameDealsScreenState extends State<GameDealsScreen> {
  final TextEditingController searchController =
      TextEditingController();
  List<Map<String, dynamic>> searchResults = [];
  bool isLoading = false;
  String errorMessage = '';
  bool hasSearched = false;
  Future<void> searchGames() async {
    String title = searchController.text.trim();
    if (title.isEmpty) {
      return;
    }
    setState(() {
      isLoading = true;
      errorMessage = '';
      hasSearched = true;
      searchResults = [];
    });
    try {
      final results =
          await ApiService.searchGames(title);
      if (!mounted) return;
      setState(() {
        searchResults = results;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        errorMessage = error.toString();
        isLoading = false;
      });

    }
  }
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1220),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1220),
        title: const Text('Game Deals'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              style: const TextStyle(
                color: Colors.white,
              ),
              decoration: InputDecoration(
                hintText: 'Search for a PC game...',
                hintStyle: const TextStyle(
                  color: Colors.white54,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFFB9A5FF),
                ),
                filled: true,
                fillColor: const Color(0xFF171F32),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (value) {
                searchGames();
              },
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : searchGames,
                icon: const Icon(Icons.search),
                label: const Text('Search Games'),
              ),
            ),
            const SizedBox(height: 20),
            if (isLoading)
              const CircularProgressIndicator(
                color: Color(0xFF9D84FF),
              ),
            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(
                  color: Colors.redAccent,
                ),
              ),
            if (!isLoading &&
                hasSearched &&
                searchResults.isEmpty &&
                errorMessage.isEmpty)
              const Text(
                'No games found.',
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: searchResults.length,
                itemBuilder: (context, index) {
                  final game = searchResults[index];
                  final imageUrl =
                      game['thumb']?.toString() ?? '';
                  final gameName =
                      game['external']?.toString() ??
                      'Unknown Game';
                  final price =
                      game['cheapest']?.toString() ??
                      'Unavailable';
                  return Card(
                    color: const Color(0xFF171F32),
                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(10),
                            child: imageUrl.isNotEmpty
                                ? Image.network(
                                    imageUrl,
                                    width: 85,
                                    height: 70,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stack) {
                                      return const SizedBox(
                                        width: 85,
                                        height: 70,
                                        child: Icon(
                                          Icons.videogame_asset,
                                          color: Colors.white70,
                                        ),
                                      );
                                    },
                                  )
                                : const SizedBox(
                                    width: 85,
                                    height: 70,
                                    child: Icon(
                                      Icons.videogame_asset,
                                      color: Colors.white70,
                                    ),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  gameName,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Cheapest price: $price',
                                  style: const TextStyle(
                                    color: Color(0xFFB9A5FF),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
